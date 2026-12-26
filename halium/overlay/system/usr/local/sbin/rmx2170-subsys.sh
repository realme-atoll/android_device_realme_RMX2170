#!/bin/sh
# Ensure host main routing table is reachable even if Android netd ran
ip rule show 2>/dev/null | grep -q "lookup main" || ip rule add from all lookup main pref 31000 2>/dev/null || true
ip -6 rule show 2>/dev/null | grep -q "lookup main" || ip -6 rule add from all lookup main pref 31000 2>/dev/null || true
mkdir -p /var/lib/udisks2 2>/dev/null || true

# Wait briefly for Android container daemons (rmt_storage, tftp_server, pd-mapper, cnss-daemon)
for i in $(seq 1 30); do
    if [ "$(getprop init.svc.cnss-daemon 2>/dev/null)" = "running" ] && [ -e /dev/subsys_modem ]; then
        break
    fi
    sleep 1
done

# Fix camera V4L2/media permissions inside the LXC Android container (ueventd leaves them 0600 root:root)
if lxc-info -n android -s 2>/dev/null | grep -q RUNNING; then
    lxc-attach -n android -- sh -c 'chown system:camera /dev/media* /dev/v4l-subdev* /dev/video* 2>/dev/null || true; chmod 0660 /dev/media* /dev/v4l-subdev* /dev/video* 2>/dev/null || true' 2>/dev/null || true
fi

# Trigger Qualcomm subsystems that Android init.qcom.rc normally kicks in early-boot
echo 1 > /sys/kernel/boot_adsp/boot 2>/dev/null || true
echo 1 > /sys/kernel/boot_cdsp/boot 2>/dev/null || true
echo 1 > /sys/devices/virtual/npu/msm_npu/boot 2>/dev/null || true

# Keep /dev/subsys_modem open in the background so modem + WLAN PD stay ONLINE
if [ -e /dev/subsys_modem ]; then
    exec 3</dev/subsys_modem
fi

# Wait for WLAN FW ready and bring up qca_cld3_wlan (wlan0)
for i in $(seq 1 60); do
    if [ -e /sys/class/net/wlan0 ]; then
        break
    fi
    if [ -e /dev/wlan ] && [ -e /dev/ipa ] && dmesg 2>/dev/null | grep -q "icnss: WLAN FW is ready"; then
        echo 1 > /dev/ipa 2>/dev/null || true
        echo ON > /dev/wlan 2>/dev/null || true
        sleep 2
    fi
    sleep 1
done

# Re-ensure routing table stays intact
ip rule show 2>/dev/null | grep -q "lookup main" || ip rule add from all lookup main pref 31000 2>/dev/null || true
ip -6 rule show 2>/dev/null | grep -q "lookup main" || ip -6 rule add from all lookup main pref 31000 2>/dev/null || true

# Reload sensors/camera/audio once ADSP/CDSP/NPU are ONLINE
if lxc-info -n android -s 2>/dev/null | grep -q RUNNING; then
    lxc-attach -n android -- sh -c 'killall android.hardware.sensors@2.0-service.multihal android.hardware.camera.provider@2.4-service_64 2>/dev/null || true' 2>/dev/null || true
fi
sleep 2
systemctl restart sensorfwd 2>/dev/null || true
if [ -d /run/user/32011 ]; then
    su -s /bin/sh phablet -c 'XDG_RUNTIME_DIR=/run/user/32011 systemctl --user restart pulseaudio' 2>/dev/null || true
fi

# Hold fd 3 (/dev/subsys_modem) open for the lifetime of the service
exec sleep infinity

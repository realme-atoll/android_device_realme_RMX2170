#!/bin/sh
# Ensure host main routing table is reachable even if Android netd ran
ip rule show 2>/dev/null | grep -q "lookup main" || ip rule add from all lookup main pref 31000 2>/dev/null || true
ip -6 rule show 2>/dev/null | grep -q "lookup main" || ip -6 rule add from all lookup main pref 31000 2>/dev/null || true

# Wait for cnss-daemon and WLAN FW ready before bringing up qca_cld3_wlan (wlan0).
for i in $(seq 1 120); do
    if [ -e /sys/class/net/wlan0 ]; then
        exit 0
    fi
    if [ -e /dev/wlan ] && [ -e /dev/ipa ] && [ "$(getprop init.svc.cnss-daemon 2>/dev/null)" = "running" ]; then
        if dmesg 2>/dev/null | grep -q "icnss: WLAN FW is ready"; then
            echo 1 > /dev/ipa 2>/dev/null || true
            echo ON > /dev/wlan 2>/dev/null || true
            sleep 2
        fi
    fi
    sleep 1
done
exit 1

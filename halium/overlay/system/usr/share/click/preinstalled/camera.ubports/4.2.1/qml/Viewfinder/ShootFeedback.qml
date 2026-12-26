/*
 * Copyright (C) 2019  eran <email>
 * SPDX-License-Identifier: GPL-3.0-or-later
 */

import QtQuick 2.12
import Lomiri.Components 1.3

Rectangle {
	id: shootFeedback
	anchors.fill: parent
	color: "black"
	visible: opacity != 0.0
	opacity: 0.0

	function start() {
		shootFeedback.opacity = 0.35;
		shootFeedbackAnimation.restart();
	}

	OpacityAnimator {
		id: shootFeedbackAnimation
		target: shootFeedback
		from: 0.35
		to: 0.0
		duration: LomiriAnimation.SnapDuration
		easing: LomiriAnimation.StandardEasing
	}
}

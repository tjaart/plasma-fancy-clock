/*
 * Copyright (C) 2014 Martin Yrjölä <martin.yrjola@gmail.com>
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License as
 * published by the Free Software Foundation; either version 2 of
 * the License or (at your option) version 3 or any later version
 * accepted by the membership of KDE e.V. (or its successor approved
 * by the membership of KDE e.V.), which shall act as a proxy
 * defined in Section 14 of version 3 of the license.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <http://www.gnu.org/licenses/>
 */

import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QtControls
import QtQuick.Dialogs


Item {
    id: colorPicker

	property color chosenColor: "white"

	signal colorChanged(color newColor)

	width: childrenRect.width
	height: childrenRect.height
	Layout.alignment: Qt.AlignVCenter

	ColorDialog {
		id: colorDialog
		options: ColorDialog.ShowAlphaChannel

		onAccepted: {
			colorPicker.chosenColor = selectedColor
			colorPicker.colorChanged(selectedColor)
		}
	}

	Rectangle {
		id: preview
		color: colorPicker.chosenColor
		radius: width / 2
		height: 20
		width: height
		opacity: enabled ? 1 : 0.5

		border.width: mouseArea.containsMouse ? 3 : 1
		border.color: Qt.darker(preview.color, 1.5)
	}

	MouseArea {
		id: mouseArea
		anchors.fill: parent
		hoverEnabled: true

		onClicked: {
			colorDialog.selectedColor = colorPicker.chosenColor
			colorDialog.open()
		}
	}
}

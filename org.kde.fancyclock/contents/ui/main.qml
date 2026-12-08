/*
 * Copyright 2017  Tjaart Blignaut <tjaartblig@gmail.com>
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License as
 * published by the Free Software Foundation; either version 2 of
 * the License, or (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <http: //www.gnu.org/licenses/>.
 */
import QtQuick
import QtQuick.Layouts
import QtQml

import org.kde.plasma.core as PlasmaCore
import org.kde.plasma.plasmoid
import org.kde.plasma.components as PlasmaComponents
import org.kde.kirigami as Kirigami

import Qt5Compat.GraphicalEffects
import org.kde.plasma.plasma5support as Plasma5Support


PlasmoidItem {
    id: root

    property bool enableTimeDisplay: Plasmoid.configuration.enableTimeDisplay
	property bool enableTimeShadow: Plasmoid.configuration.enableTimeShadow
	property string timeFormat: Plasmoid.configuration.timeFormat
	property int timeFontSize: Plasmoid.configuration.timeFontSize
	property bool useSystemFontForTime: Plasmoid.configuration.useSystemFontForTime
	property font textTimeFont: Plasmoid.configuration.textTimeFont
	property bool useSystemColorForTime: Plasmoid.configuration.useSystemColorForTime
	property color cfgTimeColor: Plasmoid.configuration.textTimeColor || Kirigami.Theme.textColor
	property double timeLetterSpacing: Plasmoid.configuration.timeLetterSpacing
	property double timeOpacity: Plasmoid.configuration.timeOpacity / 100.0

	property bool enableDateDisplay: Plasmoid.configuration.enableDateDisplay
	property bool enableDateShadow: Plasmoid.configuration.enableDateShadow
	property string dateFormat: Plasmoid.configuration.dateFormat
	property int dateFontSize: Plasmoid.configuration.dateFontSize
	property bool useSystemFontForDate: Plasmoid.configuration.useSystemFontForDate
	property font textDateFont: Plasmoid.configuration.textDateFont
	property bool useSystemColorForDate: Plasmoid.configuration.useSystemColorForDate
	property color cfgDateColor: Plasmoid.configuration.textDateColor || Kirigami.Theme.textColor
	property double dateLetterSpacing: Plasmoid.configuration.dateLetterSpacing
	property double dateOpacity: Plasmoid.configuration.dateOpacity / 100.0

	property int widgetWidth: width


	Connections {
		target: Plasmoid.configuration

		function onTextTimeColorChanged() {
			root.cfgTimeColor = Plasmoid.configuration.textTimeColor || Kirigami.Theme.textColor
		}

		function onTextDateColorChanged() {
			root.cfgDateColor = Plasmoid.configuration.textDateColor || Kirigami.Theme.textColor
		}
	}

	Plasmoid.backgroundHints: PlasmaCore.Types.NoBackground

	Plasma5Support.DataSource {
		id: dataSource
		engine: "time"
		connectedSources: ["Local"]
		interval: 500
	}

	ColumnLayout {
		id: columns
		spacing: 10
		width: root.width

		Item {
			visible: root.enableTimeDisplay
			Layout.alignment: Qt.AlignHCenter
			implicitWidth: timeLabel.implicitWidth
			implicitHeight: timeLabel.implicitHeight

			DropShadow {
				anchors.fill: timeLabel
				horizontalOffset: 3
				verticalOffset: 3
				radius: 8.0
				samples: 17
				color: "#80000000"
				source: timeLabel
				visible: root.enableTimeDisplay && root.enableTimeShadow
				opacity: root.timeOpacity
			}

			PlasmaComponents.Label {
				id: timeLabel
				visible: root.enableTimeDisplay

				text: Qt.locale().toString(dataSource.data.Local.DateTime, timeFormat)

				font.pixelSize: root.widgetWidth / timeFontSize
				font.family: root.useSystemFontForTime ? Kirigami.Theme.defaultFont.family : textTimeFont.family
				font.italic: root.useSystemFontForTime ? Kirigami.Theme.defaultFont.italic : textTimeFont.italic
				font.weight: root.useSystemFontForTime ? Kirigami.Theme.defaultFont.weight : textTimeFont.weight
				font.letterSpacing: root.timeLetterSpacing

				opacity: root.timeOpacity

				color: root.useSystemColorForTime ? Kirigami.Theme.textColor : root.cfgTimeColor
			}
		}

		Item {
			visible: root.enableDateDisplay
			Layout.alignment: Qt.AlignHCenter
			implicitWidth: dateLabel.implicitWidth
			implicitHeight: dateLabel.implicitHeight

			DropShadow {
				anchors.fill: dateLabel
				horizontalOffset: 3
				verticalOffset: 3
				radius: 8.0
				samples: 17
				color: "#80000000"
				source: dateLabel
				visible: root.enableDateDisplay && root.enableDateShadow
				opacity: root.dateOpacity
			}

			PlasmaComponents.Label {
				id: dateLabel
				visible: root.enableDateDisplay

				text: Qt.locale().toString(dataSource.data.Local.DateTime, dateFormat)

				font.pixelSize: root.widgetWidth / dateFontSize
				font.family: root.useSystemFontForDate ? Kirigami.Theme.defaultFont.family : textDateFont.family
				font.italic: root.useSystemFontForDate ? Kirigami.Theme.defaultFont.italic : textDateFont.italic
				font.weight: root.useSystemFontForDate ? Kirigami.Theme.defaultFont.weight : textDateFont.weight
				font.letterSpacing: root.dateLetterSpacing

				opacity: root.dateOpacity

				color: root.useSystemColorForDate ? Kirigami.Theme.textColor : root.cfgDateColor
			}
		}
	}
}
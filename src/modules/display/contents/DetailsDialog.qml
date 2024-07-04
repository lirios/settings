/****************************************************************************
 * This file is part of Settings.
 *
 * Copyright (C) 2018 Pier Luigi Fiorini <pierluigi.fiorini@gmail.com>
 *
 * $BEGIN_LICENSE:GPL3+$
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <http://www.gnu.org/licenses/>.
 *
 * $END_LICENSE$
 ***************************************************************************/

import QtQuick
import QtQuick.Controls.Material
import QtQuick.Layouts
import Fluid as Fluid
import Liri.Settings.Display as CppDisplay

Fluid.Dialog {
    id: detailsDialog

    property int number: 0
    property alias modes: modesCombo.model
    property alias currentMode: modesCombo.currentIndex
    property alias diagonalSize: diagonalSizeLabel.text
    property real aspectRatio: 1.0
    property alias aspectRatioString: aspectRatioLabel.text

    parent: Fluid.ApplicationWindow.window.contentItem
    modal: true
    x: (parent.width - detailsDialog.width) / 2
    y: (parent.height - detailsDialog.height) / 2
    standardButtons: Fluid.Dialog.Ok | Fluid.Dialog.Cancel

    onAccepted: {
        var newTransform = CppDisplay.OutputsModel.TransformNormal;
        if (transform90Button.checked)
            newTransform = CppDisplay.OutputsModel.Transform90;
        else if (transform180Button.checked)
            newTransform = CppDisplay.OutputsModel.Transform180;
        else if (transform270Button.checked)
            newTransform = CppDisplay.OutputsModel.Transform270;
        outputsModel.applyConfiguration(number, modesCombo.currentIndex, newTransform);
        detailsDialog.close();
    }
    onRejected: {
        detailsDialog.close();
    }

    ColumnLayout {
        id: detailsLayout
        spacing: Fluid.Units.smallSpacing

        OutputPreview {
            outputId: number
            width: 150
            height: width / aspectRatio

            Layout.alignment: Qt.AlignTop | Qt.AlignHCenter
        }

        Row {
            spacing: 0

            Fluid.ToolButton {
                id: transform90Button

                Fluid.ToolTip.text: qsTr("Rotate counterclockwise by 90\xb0")
                Fluid.ToolTip.visible: hovered

                icon.source: Fluid.Utils.iconUrl("image/rotate_left")
                checkable: true
                checked: model.transform === CppDisplay.OutputsModel.Transform90
                autoExclusive: true
            }

            Fluid.ToolButton {
                id: transform180Button

                Fluid.ToolTip.text: qsTr("Rotate by 180\xb0")
                Fluid.ToolTip.visible: hovered

                icon.source: Fluid.Utils.iconUrl("image/flip")
                checkable: true
                checked: model.transform === CppDisplay.OutputsModel.Transform180
                autoExclusive: true
            }

            Fluid.ToolButton {
                id: transform270Button

                Fluid.ToolTip.text: qsTr("Rotate clockwise by 90\xb0")
                Fluid.ToolTip.visible: hovered

                icon.source: Fluid.Utils.iconUrl("image/rotate_right")
                checkable: true
                checked: model.transform === CppDisplay.OutputsModel.Transform270
                autoExclusive: true
            }

            Layout.alignment: Qt.AlignTop | Qt.AlignHCenter
        }

        GridLayout {
            rows: 3
            columns: 2
            rowSpacing: Fluid.Units.smallSpacing
            columnSpacing: Fluid.Units.smallSpacing

            Fluid.Label {
                text: qsTr("Size:")
                visible: diagonalSizeLabel.visible
                opacity: 0.8
                horizontalAlignment: Qt.AlignRight

                Layout.minimumWidth: Fluid.Units.gu(6)
            }

            Fluid.Label {
                id: diagonalSizeLabel
                visible: text != ""
            }

            Fluid.Label {
                text: qsTr("Aspect Ratio:")
                visible: aspectRatioLabel.visible
                opacity: 0.8
                horizontalAlignment: Qt.AlignRight

                Layout.minimumWidth: Fluid.Units.gu(6)
            }

            Fluid.Label {
                id: aspectRatioLabel
                visible: text != ""
            }

            Fluid.Label {
                text: qsTr("Resolution:")
                opacity: 0.8
                horizontalAlignment: Qt.AlignRight

                Layout.minimumWidth: Fluid.Units.gu(6)
            }

            Fluid.ComboBox {
                id: modesCombo
                textRole: "name"

                Layout.minimumWidth: Fluid.Units.gu(12)
            }

            Layout.alignment: Qt.AlignTop | Qt.AlignHCenter
        }
    }
}

// SPDX-FileCopyrightText: 2021 Pier Luigi Fiorini <pierluigi.fiorini@gmail.com>
//
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Layouts
import Fluid as Fluid
import Liri.Settings.Updates

Item {
    property string defaultText: ""

    ColumnLayout {
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: parent.left
        anchors.right: parent.right

        Fluid.DialogLabel {
            id: label

            Layout.alignment: Qt.AlignHCenter
        }

        Fluid.ProgressBar {
            id: progressBar

            Layout.fillWidth: true
            Layout.leftMargin: 8
            Layout.rightMargin: 8

            from: 0
            to: 100
            indeterminate: true
        }

        Fluid.Button {
            Layout.alignment: Qt.AlignHCenter

            text: qsTr("Cancel")
            onClicked: {
                softwareUpdate.currentTransaction.cancel();
            }
        }
    }

    onVisibleChanged: {
        reset();
    }

    function reset() {
        label.text = defaultText;
        progressBar.indeterminate = true;
    }

    function updateProgress(text, percentage) {
        label.text = text;
        progressBar.indeterminate = false;
        progressBar.value = percentage;
    }
}

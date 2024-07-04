/****************************************************************************
 * This file is part of Settings.
 *
 * Copyright (C) 2019 Pier Luigi Fiorini <pierluigi.fiorini@gmail.com>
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
import QtQuick.Layouts
import Fluid as Fluid
import Liri.Settings

ModulePage {
    property var currentSettings: null

    header: Fluid.ToolBar {
        height: bar.height

        Fluid.TabBar {
            id: bar
            width: parent.width

            Fluid.TabButton {
                text: qsTr("Wallpaper")
            }

            Fluid.TabButton {
                text: qsTr("Color")
            }
        }
    }

    StackLayout {
        anchors.fill: parent
        currentIndex: bar.currentIndex

        WallpaperPage {
            settings: currentSettings
        }
        SolidPage {
            settings: currentSettings
        }
    }

    onCurrentSettingsChanged: {
        if (!currentSettings)
            return;

        switch (currentSettings.mode) {
        case "wallpaper":
            bar.currentIndex = 0;
            break;
        case "solid":
            bar.currentIndex = 1;
            break;
        default:
            break;
        }
    }
}

// SPDX-License-Identifier: GPL-2.0-or-later
//
// Backend objects shared by several tiles (one instance per widget):
//   * nightLight   - Display tile chip + PresentationMode's Night Light hook;
//   * chargeLimit  - the charge-limit slider in the Battery & Power details
//                    (+ BatteryMonitor.chargeStopThreshold);
//   * presentation - Presentation tile; also released by CenterView on
//                    widget removal and when its tile is hidden.
// Every other backend is created inside its own tile.
//
// displayModuleUsable is false when loading the installed .display module
// would end plasmashell (see tiles/displaymodule.js).

import QtQuick

import io.github.cir0cuit.mobilitycenter.core

import "tiles/displaymodule.js" as DisplayModule

QtObject {
    id: services

    property string nightLightEnableMode: "config"
    property bool presentationInhibitsNightLight: true

    // In plasmashell the application version is the Plasma version.
    readonly property bool displayModuleUsable: DisplayModule.usable(ModuleInfo.version, ModuleInfo.builtModules, Qt.application.version)

    readonly property NightLight nightLight: NightLight {
        enableMode: services.nightLightEnableMode
    }

    readonly property ChargeLimit chargeLimit: ChargeLimit {}

    readonly property PresentationMode presentation: PresentationMode {
        nightLight: services.nightLight
        inhibitNightLight: services.presentationInhibitsNightLight
    }
}

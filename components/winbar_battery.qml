import Quickshell
import Quickshell.Services.UPower
import QtQuick
import QtQuick.Layouts

Item {
    id: battery

    property var battery: UPower.DisplayDevice
    property bool charging: battery.state === UPowerDeviceState.Charging
    readonly property int percentage: Math.round (battery.percentage * 100)

    readonly property string icons: {

        if(charging) return "electric_bolt";
        if(percentage >= 100) return "battery_full";
        if (percentage <= 80) return "battery_5_bar";
        if (percentage <= 60) return "battery_4_bar";
        if (percentage <= 40 ) return "battery_3_bar";
        if (percentage <= 20 ) return "battery_2_bar";
        if (percentage <= 10 ) return "battery_1_bar";
        else return "battery_full";
    }

    Text {
        text: battery.icons
        font.family: "Material Symbols Rounded"
        anchors.left: parent.left
        y: 5
        font.pixelSize: 22
        font.variableAxes: {
        "FILL": 1.0,
        "wght": 500,
        "GRAD": 200,
        "opsz": 16
        }
    }
}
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
        if (percentage <= 80 && percentage >= 60) return "battery_5_bar";
        if (percentage <= 60 && percentage >= 40) return "battery_4_bar";
        if (percentage <= 40 && percentage >= 20) return "battery_3_bar";
        if (percentage <= 20 && percentage >= 10) return "battery_2_bar";
        if (percentage <= 10 && percentage > 0) return "battery_1_bar";
        if (percentage == 0) return "bolt_boost"; //pc fallback
        else return "battery_full";
    }

    Text {
        text: battery.icons
        font.family: "Material Symbols Rounded"
        anchors.left: parent.left
        anchors.leftMargin: 2
        y: 5
        font.pixelSize: 21
        font.variableAxes: {
        "FILL": 1.0,
        "wght": 600,
        "GRAD": 200,
        "opsz": 2
        }

    Text {
        id: percent

        text: battery.percentage === 0 ? "100%" : battery.percentage + "%"
        anchors.centerIn: parent
        anchors.horizontalCenterOffset: 29
        font.family: "jetBrains Mono"
        font.pixelSize: 14
        font.weight: Font.DemiBold
    }
    }
}
import Quickshell
import Quickshell.Windows
import QtQuick
import QtQuick.Layouts

Item {
    id: root 
    

    property var wifiDevice: Network.devices.value.find(d => d.type === DeviceType.Wifi)
    property var isActive: wifiDevice ? WifiDevice.networks.value.find(n => n.connected) : null

    readonly property real singalStrenght: isActive ? isActive.singalStrenght : 0

    readonly property string icons: {
    if (!Network.wifiRadioOn || Network.activeSsid === "")
        return "signal_wifi_off";

    if (Network.activeSignalQuality >= 80) return "signal_wifi_4_bar";
    if (Network.activeSignalQuality >= 60) return "signal_wifi_3_bar";
    if (Network.activeSignalQuality >= 40) return "signal_wifi_2_bar";
    return "signal_wifi_1_bar";
    }

    Text {
        text: root.icons
        color: "#000000"
        font.family: "Material Symbols Rounded"
        font.pixelSize: 27
        x: 22
        y: 2
        font.variableAxes: {
       "FILL": 1,
       "wght": 900,
       "GRAD": 100,
       "opsz": 12
}


    }
}
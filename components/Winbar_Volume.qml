import Quickshell
import Quickshell.Services.Pipewire
import QtQuick
import QtQuick.Controls

Item {
    id: audioInfo

    property var sink: Pipewire.defaultAudioSink

    readonly property bool ready: sink && sink.ready 
    readonly property bool muted: sink && sink.ready ? sink.audio.muted : false
    readonly property int vol: ready ? Math.round(sink.audio.volume * 100) : 0

    Text {

        id: icons

        text: muted ? "volume_off" : vol <= 50 ? "volume_down" : "volume_up"
        anchors.left : parent.left
        anchors.leftMargin: 2
        anchors.verticalCenter: parent.verticalCenter
        color: "#080606"
        font.family: "Material Symbols Rounded"
        font.pixelSize: 22
        font.variableAxes: {
        "FILL": 1.0,
        "wght": 500,
        "GRAD": 200,
        "opsz": 16
        }

        
    }

    Text {
        text: vol + "%"
        x: 24.5
        y: 10
        color: "#080606"
        font.family: "jetBrains Mono"
        font.pixelSize: 14
        font.weight: Font.DemiBold
        font.letterSpacing: 1

    }
    
    PwObjectTracker {
        objects: [root.sink]
    }

}
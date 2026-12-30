import Quickshell
import Quickshell.Services.Mpris
import QtQuick
import QtQuick.Layouts

Item {
    id: root

    readonly property var player: Mpris.players.values.find(p => p.isPlaying) ?? Mpris.players.values[0] ?? null

    Text {
        text: root.player?.trackTitle || "Nothing is playing" 
        color: "#e8e8e8"
        font.family: "JetBrains Mono"
        font.pixelSize : 15
        width: 170
        font.weight: Font.Bold
        elide: Text.ElideRight
        x: 4
    }

    Text {
        text: "headphones"
        x: -18
        y: 1 
        color: "#bcd6ff"
        font.family: "Material Symbols Rounded"
        font.pixelSize : 15
        font.variableAxes: {
        "FILL": 1.0,
        "wght": 500,
        "GRAD": 200,
        "opsz": 16
        }

    Text {
        id: play
        text: root.player?.isPlaying ? "pause" : "play_arrow"
        font.family: "Material Symbols Rounded"
        color: "#ffffff"
        x: 210
        y: -5
        font.pixelSize : 23
        font.variableAxes: {
        "FILL": 1.0,
        "wght": 500,
        "GRAD": 200,
        "opsz": 16
        }
        scale: root.player?.isPlaying ? 1 : 0.85
        
        Behavior on scale {
            NumberAnimation {duration: 230; easing.type: Easing.InOutCubic}
        }

        MouseArea {
            anchors.fill: parent

            onClicked: {
                if (root.player && root.player.canControl)
                root.player.togglePlaying()
            }
        }
    }
    }

}
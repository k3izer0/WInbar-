import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import Quickshell.Io

Row {
    id: workspaceRow

     FileView {
        id: winuxIntegration

        path: Quickshell.shellPath("config.json")
        watchChanges: true
        onFileChanged: reload()

        JsonAdapter {
            id: themes 

            property JsonObject scheme: JsonObject {
                property string workspace_dots: ""      //gon do fallback later
                property string workspace_indicator: ""
                property string icons: ""
                property string background: ""
                property string second_background: ""
                property string muted: ""
            }

        }

    }

    anchors.left: parent.left
    y: 13
    anchors.leftMargin: 7
    spacing: 9

    Repeater {

        model: 7
        

        Rectangle {

            required property int index
            property bool isActive: Hyprland.focusedWorkspace?.id === index + 1

            width: isActive ? 35 : 20
            height: isActive ? 20 : 20
            radius: isActive ? 10 : 999
            color: isActive ? themes.scheme.workspace_indicator : themes.scheme.workspace_dots
            border.color: "Transparent"
            anchors.verticalCenter: parent.verticalCenter

            Behavior on width {
                NumberAnimation {duration: 240; easing.type: Easing.OutBack}
            }
        }
    }
}
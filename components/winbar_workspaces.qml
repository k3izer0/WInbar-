import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

Row {
    id: workspaceRow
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
            color: isActive ? "#2b90e8" : "#24263d"
            border.color: "transparent"
            anchors.verticalCenter: parent.verticalCenter

            Behavior on width {
                NumberAnimation {duration: 160; easing.type: Easing.OutQuint}
            }
        }
    }
}
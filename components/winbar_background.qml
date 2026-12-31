//author: k3izer0
//license terms: MIT (visit the github repository for additional information)
//credits: inspired by ilyamiros serpantinum shell top bar
import QtQuick
import Quickshell
import QtQuick.Shapes
import QtQuick.Shapes.DesignHelpers 6.11
import Quickshell.Wayland
import Quickshell.Io

PanelWindow {
    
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

    WlrLayershell.namespace: "quickshell:winbar"

    anchors {
        top: true
        left: true
        right: true
    }

    margins {
        top: -6
    }

    color: "transparent"
    height: 70

    RectangleShape {

    width: parent.width - 1290
    height: 70
    anchors.top: parent.top
    anchors.horizontalCenter: parent.horizontalCenter
    topLeftRadius: 0
    topRightRadius: 0
    bottomLeftRadius: 17
    bottomRightRadius: 17
    fillColor: themes.scheme.background
    Rectangle {
        
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        anchors.verticalCenterOffset: 0
        width: 1250
        color: "transparent"

        // LEFT GROUP
        Row {
            anchors.left: parent.left
            anchors.leftMargin: 5
            anchors.verticalCenter: parent.verticalCenter
            spacing: 7

            Rectangle {
                width: 50
                height: 48
                radius: 10

                color: themes.scheme.second_background
                

                

                    Text {

                        id: settingsIcon

                        text: "settings"
                        font.family: "Material Symbols Rounded"
                        font.pixelSize: 25
                        font.variableAxes: {
                        "FILL": 1.0,
                        "wght": 500,
                        "GRAD": 200,
                        "opsz": 16
                        }
                        color: themes.scheme.workspace_indicator
                        anchors.centerIn: parent

                        rotation: 0

                        RotationAnimation {
                            id: gearSpin
                            target: settingsIcon
                            property: "rotation"
                            from: 0
                            to: 360
                            duration: 600
                            easing.type : Easing.OutBack
                            easing.amplitude: 1.5
                        }

                        MouseArea {
                            anchors.fill: parent

                            onClicked: {
                                gearSpin.start()
                                Quickshell.execDetached(["cmd", "/c", "start", "", "ms-settings:"])
                            }
                        }
                    }
                }
            

            Rectangle {
                width: 230
                height: 48
                radius: 10
                color: themes.scheme.second_background

                Winbar_Workspaces {
                    
                }
            }

            Rectangle {
                width: 200
                height: 48
                radius: 10
                color: themes.scheme.second_background
            }
        }

        // CENTER GROUP
        Row {
            anchors.centerIn: parent
            spacing: 1
            anchors.horizontalCenterOffset: 37

            Rectangle {
                width: 380
                height: 48
                radius: 10
                color: themes.scheme.second_background

                Winbar_Clock {

                    x: 160
                    y: 4
                }

                Winbar_Date {
                    x: 160
                    y: 25
                }

                Winbar_Youtube {
                    x: -115
                    y: 15
                    
                }
            }

           
        }

        // RIGHT GROUP 
        Row {
            anchors.right: parent.right
            anchors.rightMargin: 5
            anchors.verticalCenter: parent.verticalCenter
            spacing: 5

            Rectangle {
                width: 55
                height: 48
                radius: 12
                color: themes.scheme.second_background
                
            }

            Rectangle {
                width: 350
                height: 48
                radius: 10
                color: themes.scheme.second_background
                
                RectangleShape {
                    width: 90
                    height: 37
                    radius: 7
                    y: 5
                    x: 7

                    strokeColor: "transparent"

                    fillGradient: LinearGradient {
                        x1: 0
                        y1: 0
                        x2: 90
                        y2: 37

                        GradientStop { position: 0.0; color: themes.scheme.workspace_indicator}
                        GradientStop { position: 1.0; color: themes.scheme.workspace_indicator}
                    }

                    Winbar_Battery {
                            anchors.fill: parent
                    }
                }

                RectangleShape {
                    width: 90
                    height: 37
                    radius: 7
                    y: 5
                    x: 101

                    strokeColor: "transparent"

                    fillGradient: LinearGradient {
                    
                    x1: 0
                    y1: 0
                    x2: 90
                    y2: 37

                    GradientStop { position: 0.0; color: themes.scheme.workspace_indicator }
                    GradientStop { position: 1.0; color: themes.scheme.workspace_indicator }

                    }

                     Winbar_Volume {

                            anchors.fill: parent
                     }

                    RectangleShape {
                        width: 75
                        height: 37
                        radius: 7
                        y: 0
                        x: 95
                        strokeColor : "transparent"

                        fillGradient: LinearGradient {
                            x1: 0
                            y1: 0
                            x2: 65
                            y2: 37

                            GradientStop { position: 0.0; color: themes.scheme.workspace_indicator }
                            GradientStop { position: 1.0; color: "#d4ffffff"}
                        }
                    
                    Winbar_Network {

                    }
                       
                    }

                    
                    RectangleShape {

                        Text {
                        text: "bluetooth"
                        font.family: "Material Symbols Rounded"
                        color: '#000000'
                        x:20
                        y: 2
                        font.pixelSize : 27
                        font.variableAxes: {
                        "FILL": 1.0,
                        "wght": 500,
                        "GRAD": 200,
                        "opsz": 16
                        }
                      }
                        width: 65
                        height: 37
                        radius: 7
                        y: 0
                        x: 175
                        strokeColor : "transparent"

                        fillGradient: LinearGradient {
                            x1: 0
                            y1: 0
                            x2: 65
                            y2: 37

                            GradientStop { position: 0.0; color: themes.scheme.workspace_indicator }
                            GradientStop { position: 1.0; color: '#d4ffffff'}
                        }
                        
                    }
                    
                }
          }
        }
      }
   }
}
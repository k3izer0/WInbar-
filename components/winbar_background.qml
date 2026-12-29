//author: k3izer0
//license terms: MIT (visit the github repository for additional information)
//credits: inspired by ilyamiros serpantinum shell top bar

import QtQuick
import Quickshell
import QtQuick.Shapes
import QtQuick.Shapes.DesignHelpers 6.11

PanelWindow {
    anchors {
        top: true
        left: true
        right: true
    }

    margins {
        top: 8
    }

    color: "transparent"
    height: 48

    Rectangle {
        
        anchors.fill: parent
        color: "transparent"

        // LEFT GROUP
        Row {
            anchors.left: parent.left
            anchors.leftMargin: 5
            anchors.verticalCenter: parent.verticalCenter
            spacing: 5

            Rectangle {
                width: 50
                height: 48
                radius: 10
                color: "#101416"

                Rectangle {
                    width: 33
                    height: 38
                    anchors.centerIn: parent
                    radius: 7
                    color: '#242729'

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
                        color: '#ffe6bc'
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
            }

            Rectangle {
                width: 230
                height: 48
                radius: 10
                color: "#101416"
            }

            Rectangle {
                width: 200
                height: 48
                radius: 10
                color: "#101416"
            }
        }

        // CENTER GROUP
        Row {
            anchors.centerIn: parent
            spacing: 5

            Rectangle {
                width: 330
                height: 48
                radius: 10
                color: "#101416"

                Winbar_Clock {

                    x: 17
                    y: 4
                }

                Winbar_Date {
                    x: 17
                    y: 25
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
                width: 50
                height: 48
                radius: 10
                color: "#101416"
                
            }

            Rectangle {
                width: 350
                height: 48
                radius: 10
                color: "#101416"
                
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

                        GradientStop { position: 0.0; color: "#FFB02E"}
                        GradientStop { position: 1.0; color: "#ffffff"}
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

                    GradientStop { position: 0.0; color: "#FF9F43" }
                    GradientStop { position: 1.0; color: "#ffffff" }

                    }

                    RectangleShape {
                        width: 65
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

                            GradientStop { position: 0.0; color: '#FFB02E' }
                            GradientStop { position: 1.0; color: "#ffffff"}
                        }
                    }

                    RectangleShape {
                        width: 75
                        height: 37
                        radius: 7
                        y: 0
                        x: 165
                        strokeColor : "transparent"

                        fillGradient: LinearGradient {
                            x1: 0
                            y1: 0
                            x2: 65
                            y2: 37

                            GradientStop { position: 0.0; color: '#E8B04A' }
                            GradientStop { position: 1.0; color: "#ffffff"}
                        }

                        Winbar_Volume {

                            anchors.fill: parent

                            Text {
                                
                                color: "#ffe6bc"
                                font.family: "Material Symbols Rounded"
                                font.pixelSize: 35
                                y: -2
                                x: 2
                                
                            }
                        }
                    }
                    
                }
            }
        }
    }
}
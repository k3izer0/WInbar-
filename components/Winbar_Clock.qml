//author: k3izer0
//license terms: MIT (visit the github repository for additional information)
//credits: inspired by ilyamiros serpantinum shell top bar

import QtQuick
import Quickshell

Text {
    SystemClock {
        id: clock
        precision: SystemClock.Seconds
    }

    text: Qt.formatDateTime(clock.date, "HH:mm:ss")

    color: "#fbde80"
    font.pixelSize: 20
    font.family: "Consolasr"
    font.bold: true
}
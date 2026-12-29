//author: k3izer0
//license terms: MIT (visit the github repository for additional information)
//credits: inspired by ilyamiros serpantinum shell top bar

import QtQuick
import Quickshell

Text {
    SystemClock {
        id: currentDate
        precision: SystemClock.Seconds
    }

    text: Qt.formatDateTime(currentDate.date, "dddd, dd MMMM")

    color: '#e8e8e8'
    font.pixelSize: 15
    font.family: "jetBrains Mono"
    font.bold: false
    font.letterSpacing: 1
}
//author: k3izer0
//license terms: MIT (visit the github repository for additional information)
//credits: inspired by ilyamiros serpantinum shell top bar

import QtQuick
import Quickshell
import Quickshell.Io

Item {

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

Text {
    SystemClock {
        id: clock
        precision: SystemClock.Seconds
    }

    text: Qt.formatDateTime(clock.date, "HH:mm:ss")

    color: themes.scheme.workspace_indicator
    font.pixelSize: 20
    font.family: "jetBrains Mono"
    font.weight: Font.DemiBold
    font.letterSpacing: 1
  }

}
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: page
    objectName: "terminalPage"
    property var lines: [
        { prompt: false, text: "AERIS Terminal Preview" },
        { prompt: false, text: "Only local help text is available. Commands are never passed to the host shell." },
        { prompt: true, text: "help" },
        { prompt: false, text: "Available preview commands: help, about, clear" }
    ]

    function runPreviewCommand(command) {
        const value = command.trim().toLocaleLowerCase()
        if (!value)
            return
        if (value === "clear") {
            lines = []
            return
        }
        let response = "Preview only: this command is not executed. Type help to see available preview commands."
        if (value === "help")
            response = "Available preview commands: help, about, clear"
        else if (value === "about")
            response = "AERIS is an early desktop-shell prototype, not a complete operating system."
        lines = lines.concat([{ prompt: true, text: command }, { prompt: false, text: response }])
    }

    Rectangle {
        anchors.fill: parent
        anchors.margins: 22
        radius: 18
        color: "#d60b1020"
        border.color: "#384968"

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 18
            spacing: 12
            RowLayout {
                Layout.fillWidth: true
                ColumnLayout {
                    spacing: 4
                    Text { text: "Terminal"; color: "#f4f6ff"; font.pixelSize: 24; font.weight: Font.Medium }
                    Text { text: "Safe command preview · no host shell is connected"; color: "#93a2bd"; font.pixelSize: 10 }
                }
                Item { Layout.fillWidth: true }
                Rectangle {
                    radius: 8
                    color: "#302b3e"
                    border.color: "#65517d"
                    implicitWidth: terminalBadge.implicitWidth + 18
                    implicitHeight: 27
                    Text { id: terminalBadge; anchors.centerIn: parent; text: "SIMULATED"; color: "#dfc9ff"; font.pixelSize: 9; font.weight: Font.DemiBold; font.letterSpacing: 0.6 }
                }
            }
            ListView {
                id: terminalOutput
                objectName: "terminalOutput"
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                model: page.lines
                delegate: Text {
                    width: terminalOutput.width
                    text: (modelData.prompt ? "aeris@preview:~$ " : "") + modelData.text
                    color: modelData.prompt ? "#9ed0c4" : "#d1d9e8"
                    font.family: "Consolas"
                    font.pixelSize: 12
                    wrapMode: Text.Wrap
                    padding: 3
                }
                onCountChanged: positionViewAtEnd()
            }
            TextField {
                id: commandInput
                objectName: "terminalCommandInput"
                Layout.fillWidth: true
                placeholderText: "Try help, about or clear"
                Accessible.name: "Enter a safe terminal preview command"
                color: "#e5edff"
                placeholderTextColor: "#8190aa"
                font.family: "Consolas"
                background: Rectangle { radius: 10; color: "#172238"; border.color: "#465c7c" }
                onAccepted: {
                    page.runPreviewCommand(text)
                    text = ""
                }
            }
        }
    }
}

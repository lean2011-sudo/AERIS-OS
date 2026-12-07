import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: page
    objectName: "aboutPage"
    signal navigateRequested(string pageName)

    ScrollView {
        anchors.fill: parent
        contentWidth: availableWidth
        clip: true
        ColumnLayout {
            width: parent.width
            spacing: 16
            RowLayout {
                Layout.fillWidth: true
                Layout.topMargin: 8
                ColumnLayout {
                    spacing: 5
                    Text { text: "About AERIS"; color: "#f4f6ff"; font.pixelSize: 28; font.weight: Font.Medium }
                    Text { text: "Project overview and current scope"; color: "#93a2bd"; font.pixelSize: 12 }
                }
                Item { Layout.fillWidth: true }
                Rectangle {
                    radius: 10
                    color: "#302b3e"
                    border.color: "#65517d"
                    implicitWidth: status.implicitWidth + 20
                    implicitHeight: 32
                    Text { id: status; anchors.centerIn: parent; text: "EARLY DEVELOPMENT"; color: "#dfc9ff"; font.pixelSize: 9; font.weight: Font.DemiBold; font.letterSpacing: 0.6 }
                }
            }
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 160
                radius: 20
                color: "#a51b2940"
                border.color: "#30ffffff"
                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 24
                    spacing: 10
                    Text { text: "AERIS OS"; color: "#f2f5ff"; font.pixelSize: 24; font.weight: Font.Light }
                    Text {
                        Layout.fillWidth: true
                        text: "AERIS is an in-progress Linux distribution project. This application is its Qt Quick desktop-shell prototype, not a bootable operating system."
                        color: "#aebbd1"
                        font.pixelSize: 12
                        wrapMode: Text.WordWrap
                    }
                    Text { text: "Desktop shell · Qt 6 · QML"; color: "#91a7cb"; font.pixelSize: 10 }
                }
            }
            Text { text: "WHAT THIS PREVIEW INCLUDES"; color: "#8fa4c5"; font.pixelSize: 10; font.letterSpacing: 1.4 }
            GridLayout {
                Layout.fillWidth: true
                columns: width >= 820 ? 2 : 1
                rowSpacing: 12
                columnSpacing: 12
                Repeater {
                    model: [
                        { title: "Navigation", body: "A shared dock and launcher switch between the shell's preview pages." },
                        { title: "Local examples", body: "Files and Store show bundled sample data only." },
                        { title: "No system services", body: "Networking, package installation and host shell commands are not connected." },
                        { title: "No distribution image", body: "There is no installer, bootable ISO, compositor or window manager in this milestone." }
                    ]
                    delegate: Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 98
                        radius: 14
                        color: "#8d1a2840"
                        border.color: "#24ffffff"
                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 16
                            spacing: 6
                            Text { text: modelData.title; color: "#e5edff"; font.pixelSize: 12; font.weight: Font.Medium }
                            Text { text: modelData.body; color: "#9eabc3"; font.pixelSize: 10; wrapMode: Text.WordWrap; Layout.fillWidth: true }
                        }
                    }
                }
            }
            Button { text: "Return to Home"; onClicked: page.navigateRequested("Home"); Layout.topMargin: 2 }
        }
    }
}

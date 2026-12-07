import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: page
    objectName: "homePage"
    property date currentTime: new Date()
    signal navigateRequested(string pageName)

    ScrollView {
        anchors.fill: parent
        contentWidth: availableWidth
        clip: true

        ColumnLayout {
            width: parent.width
            spacing: 20

            RowLayout {
                Layout.fillWidth: true
                Layout.topMargin: 8
                ColumnLayout {
                    spacing: 5
                    Text { text: "Good to see you."; color: "#f5f7ff"; font.pixelSize: 30; font.weight: Font.Light }
                    Text { text: Qt.formatDate(page.currentTime, "dddd, d MMMM yyyy") + "  ·  AERIS desktop preview"; color: "#9eabc3"; font.pixelSize: 13 }
                }
                Item { Layout.fillWidth: true }
                Rectangle {
                    radius: 11
                    color: "#263550"
                    border.color: "#405779"
                    implicitWidth: statusLabel.implicitWidth + 24
                    implicitHeight: 34
                    Text { id: statusLabel; anchors.centerIn: parent; text: "LOCAL PREVIEW"; color: "#c2d4f5"; font.pixelSize: 10; font.weight: Font.DemiBold; font.letterSpacing: 1 }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 180
                radius: 22
                color: "#a51b2940"
                border.color: "#30ffffff"
                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 24
                    spacing: 24
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 10
                        Text { text: "A calmer space to get things done."; color: "#f2f5ff"; font.pixelSize: 22; font.weight: Font.Medium; wrapMode: Text.WordWrap; Layout.fillWidth: true }
                        Text { text: "Explore the desktop pages. Files, Store, Browser and Terminal are interactive previews; they do not access system services."; color: "#aebbd1"; font.pixelSize: 12; wrapMode: Text.WordWrap; Layout.fillWidth: true }
                        Button {
                            objectName: "homeOpenFiles"
                            text: "Browse files"
                            onClicked: page.navigateRequested("Files")
                            Accessible.name: "Open Files preview"
                        }
                    }
                    Rectangle {
                        Layout.preferredWidth: 150
                        Layout.fillHeight: true
                        radius: 18
                        color: "#243653"
                        ColumnLayout {
                            anchors.centerIn: parent
                            Text { text: "AERIS"; color: "#dce7ff"; font.pixelSize: 24; font.weight: Font.Light; Layout.alignment: Qt.AlignHCenter }
                            Text { text: "DESKTOP SHELL"; color: "#91a7cb"; font.pixelSize: 9; font.letterSpacing: 1.4; Layout.alignment: Qt.AlignHCenter }
                        }
                    }
                }
            }

            Text { text: "YOUR WORKSPACE"; color: "#8fa4c5"; font.pixelSize: 10; font.letterSpacing: 1.5; Layout.topMargin: 3 }

            GridLayout {
                id: pageGrid
                Layout.fillWidth: true
                columns: width >= 980 ? 3 : width >= 620 ? 2 : 1
                rowSpacing: 12
                columnSpacing: 12

                Repeater {
                    model: [
                        { name: "Files", glyph: "▣", detail: "Browse a sample folder structure", tint: "#91b9ed" },
                        { name: "Browser", glyph: "◉", detail: "Explore a local browser preview", tint: "#8ed0d2" },
                        { name: "Store", glyph: "◇", detail: "Discover sample applications", tint: "#c5a5ef" },
                        { name: "Terminal", glyph: ">_", detail: "Try safe preview commands", tint: "#9ca8ff" },
                        { name: "About", glyph: "✦", detail: "Project status and limitations", tint: "#a9c5ff" }
                    ]
                    delegate: Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 112
                        activeFocusOnTab: true
                        Keys.onReturnPressed: page.navigateRequested(modelData.name)
                        Keys.onSpacePressed: page.navigateRequested(modelData.name)
                        radius: 16
                        color: tileMouse.containsMouse ? "#30425f" : "#a51b2940"
                        border.color: "#30ffffff"
                        Behavior on color { ColorAnimation { duration: 130 } }
                        RowLayout {
                            anchors.fill: parent
                            anchors.margins: 17
                            spacing: 14
                            Text { text: modelData.glyph; color: modelData.tint; font.pixelSize: 27 }
                            ColumnLayout {
                                Layout.fillWidth: true
                                spacing: 5
                                Text { text: modelData.name; color: "#eef3ff"; font.pixelSize: 14; font.weight: Font.Medium }
                                Text { text: modelData.detail; color: "#9eabc3"; font.pixelSize: 11; wrapMode: Text.WordWrap; Layout.fillWidth: true }
                            }
                            Text { text: "›"; color: "#9eabc3"; font.pixelSize: 23 }
                        }
                        MouseArea {
                            id: tileMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: page.navigateRequested(modelData.name)
                        }
                        Accessible.role: Accessible.Button
                        Accessible.name: "Open " + modelData.name + " preview"
                    }
                }
            }
        }
    }
}

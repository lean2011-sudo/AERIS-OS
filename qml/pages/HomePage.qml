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
            spacing: 22

            RowLayout {
                Layout.fillWidth: true
                Layout.topMargin: 12
                ColumnLayout {
                    spacing: 5
                    Text {
                        text: "Good to see you."
                        color: "#f7f8fc"
                        font.pixelSize: 34
                        font.weight: Font.Light
                        font.letterSpacing: -0.7
                    }
                    Text {
                        text: Qt.formatDate(page.currentTime, "dddd, d MMMM yyyy")
                        color: "#b2bdcf"
                        font.pixelSize: 13
                    }
                }
                Item { Layout.fillWidth: true }
                Rectangle {
                    radius: 16
                    color: "#302d3746"
                    border.color: "#42ffffff"
                    implicitWidth: statusLabel.implicitWidth + 26
                    implicitHeight: 34
                    Row {
                        anchors.centerIn: parent
                        spacing: 8
                        Rectangle { width: 7; height: 7; radius: 4; color: "#75d6a0"; anchors.verticalCenter: parent.verticalCenter }
                        Text {
                            id: statusLabel
                            text: "LOCAL PREVIEW"
                            color: "#e1e7f1"
                            font.pixelSize: 9
                            font.weight: Font.DemiBold
                            font.letterSpacing: 1.1
                        }
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 214
                radius: 26
                color: "#a91e2a40"
                border.color: "#50ffffff"
                clip: true

                Rectangle {
                    width: 360; height: 360; radius: 180
                    anchors.right: parent.right
                    anchors.rightMargin: 60
                    anchors.verticalCenter: parent.verticalCenter
                    opacity: 0.26
                    gradient: Gradient {
                        GradientStop { position: 0.0; color: "#6c9fe1" }
                        GradientStop { position: 1.0; color: "#6c9fe100" }
                    }
                }
                Rectangle {
                    width: 230; height: 230; radius: 115
                    anchors.right: parent.right
                    anchors.rightMargin: 210
                    anchors.verticalCenter: parent.verticalCenter
                    opacity: 0.18
                    color: "#9276c6"
                }

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 30
                    spacing: 22
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 12
                        Text {
                            text: "A calmer space to get things done."
                            color: "#f7f8fc"
                            font.pixelSize: 25
                            font.weight: Font.Medium
                            font.letterSpacing: -0.35
                            wrapMode: Text.WordWrap
                            Layout.fillWidth: true
                        }
                        Text {
                            text: "A focused desktop, thoughtfully arranged around your day."
                            color: "#c0cad9"
                            font.pixelSize: 12
                            wrapMode: Text.WordWrap
                            Layout.fillWidth: true
                        }
                        Button {
                            objectName: "homeOpenFiles"
                            text: "Browse files  ›"
                            onClicked: page.navigateRequested("Files")
                            Accessible.name: "Open Files preview"
                        }
                    }
                    Rectangle {
                        Layout.preferredWidth: 154
                        Layout.preferredHeight: 154
                        radius: 34
                        color: "#374b6b"
                        border.color: "#65ffffff"
                        gradient: Gradient {
                            GradientStop { position: 0.0; color: "#526d98" }
                            GradientStop { position: 1.0; color: "#293b59" }
                        }
                        Column {
                            anchors.centerIn: parent
                            spacing: 8
                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: "✦"
                                color: "#f4f6fb"
                                font.pixelSize: 40
                            }
                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: "AERIS"
                                color: "#f4f6fb"
                                font.pixelSize: 16
                                font.weight: Font.DemiBold
                                font.letterSpacing: 2
                            }
                        }
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 12
                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 78
                    radius: 18
                    color: "#801b2639"
                    border.color: "#28ffffff"
                    Column {
                        anchors.left: parent.left
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.leftMargin: 18
                        spacing: 5
                        Text { text: "YOUR DESKTOP"; color: "#8799b4"; font.pixelSize: 9; font.letterSpacing: 1.4 }
                        Text { text: "Everything in its place."; color: "#e8edf5"; font.pixelSize: 13; font.weight: Font.Medium }
                    }
                }
                Rectangle {
                    Layout.preferredWidth: 176
                    Layout.preferredHeight: 78
                    radius: 18
                    color: "#801b2639"
                    border.color: "#28ffffff"
                    Column {
                        anchors.centerIn: parent
                        spacing: 5
                        Text {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: Qt.formatDateTime(page.currentTime, "hh:mm")
                            color: "#f4f6fb"
                            font.pixelSize: 22
                            font.weight: Font.Light
                        }
                        Text {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: Qt.formatDateTime(page.currentTime, "dddd")
                            color: "#aebbd0"
                            font.pixelSize: 10
                        }
                    }
                }
            }

            Text {
                text: "FAVORITES"
                color: "#a1afc4"
                font.pixelSize: 10
                font.weight: Font.DemiBold
                font.letterSpacing: 1.5
                Layout.topMargin: 2
            }

            GridLayout {
                id: pageGrid
                Layout.fillWidth: true
                columns: width >= 980 ? 3 : width >= 620 ? 2 : 1
                rowSpacing: 13
                columnSpacing: 13

                Repeater {
                    model: [
                        { name: "Files", glyph: "▣", detail: "Browse your folders", tint: "#9bc8f5", base: "#386da2" },
                        { name: "Browser", glyph: "◉", detail: "Explore the web preview", tint: "#a6e3e1", base: "#347f83" },
                        { name: "Store", glyph: "A", detail: "Discover applications", tint: "#e0c3ff", base: "#74549b" },
                        { name: "Terminal", glyph: ">_", detail: "Command-line preview", tint: "#d0d5ff", base: "#515b89" },
                        { name: "About", glyph: "✦", detail: "About this project", tint: "#d6e2ff", base: "#526b98" }
                    ]
                    delegate: Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 104
                        activeFocusOnTab: true
                        Keys.onReturnPressed: page.navigateRequested(modelData.name)
                        Keys.onSpacePressed: page.navigateRequested(modelData.name)
                        radius: 19
                        color: tileMouse.containsMouse ? "#bd2b3a53" : "#861b2639"
                        border.color: tileMouse.containsMouse ? "#65ffffff" : "#30ffffff"
                        Behavior on color { ColorAnimation { duration: 140 } }
                        RowLayout {
                            anchors.fill: parent
                            anchors.margins: 16
                            spacing: 14
                            Rectangle {
                                Layout.preferredWidth: 48
                                Layout.preferredHeight: 48
                                radius: 14
                                gradient: Gradient {
                                    GradientStop { position: 0.0; color: Qt.lighter(modelData.base, 1.28) }
                                    GradientStop { position: 1.0; color: modelData.base }
                                }
                                border.color: "#45ffffff"
                                Text {
                                    anchors.centerIn: parent
                                    text: modelData.glyph
                                    color: modelData.tint
                                    font.pixelSize: 23
                                    font.weight: Font.Medium
                                }
                            }
                            ColumnLayout {
                                Layout.fillWidth: true
                                spacing: 5
                                Text { text: modelData.name; color: "#f0f3f8"; font.pixelSize: 13; font.weight: Font.DemiBold }
                                Text { text: modelData.detail; color: "#aebbd0"; font.pixelSize: 10; wrapMode: Text.WordWrap; Layout.fillWidth: true }
                            }
                            Text { text: "›"; color: "#9eabc0"; font.pixelSize: 23 }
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

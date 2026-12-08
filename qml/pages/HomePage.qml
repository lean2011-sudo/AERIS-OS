import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: page
    objectName: "homePage"
    property date currentTime: new Date()
    signal navigateRequested(string pageName)

    readonly property color primaryText: "#f5f6fa"
    readonly property color secondaryText: "#b8bfce"
    readonly property color glass: "#b91b2230"
    readonly property color glassStrong: "#df171e2b"

    Rectangle {
        anchors.fill: parent
        color: "transparent"
    }

    ScrollView {
        anchors.fill: parent
        clip: true
        contentWidth: availableWidth
        ScrollBar.vertical.policy: ScrollBar.AsNeeded

        ColumnLayout {
            width: parent.width
            spacing: 20

            RowLayout {
                Layout.fillWidth: true
                Layout.topMargin: 12
                ColumnLayout {
                    spacing: 3
                    Text {
                        text: Qt.formatDate(page.currentTime, "dddd")
                        color: "#b7c1d2"
                        font.pixelSize: 14
                        font.weight: Font.Medium
                    }
                    Text {
                        text: Qt.formatDate(page.currentTime, "d MMMM")
                        color: page.primaryText
                        font.pixelSize: 34
                        font.weight: Font.Light
                        font.letterSpacing: -1.0
                    }
                }
                Item { Layout.fillWidth: true }
                Column {
                    spacing: 3
                    Text {
                        text: Qt.formatDateTime(page.currentTime, "hh:mm")
                        color: page.primaryText
                        font.pixelSize: 27
                        font.weight: Font.Light
                        horizontalAlignment: Text.AlignRight
                    }
                    Text {
                        text: "AERIS WORKSPACE"
                        color: "#9daac0"
                        font.pixelSize: 9
                        font.letterSpacing: 1.8
                        horizontalAlignment: Text.AlignRight
                    }
                }
            }

            // Large welcome panel with the quiet, layered look of macOS widgets.
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 178
                radius: 25
                clip: true
                color: "#a91a2639"
                border.color: "#42ffffff"

                Rectangle {
                    width: 420; height: 420; radius: 210
                    x: parent.width - 360; y: -205
                    opacity: 0.42
                    gradient: Gradient {
                        GradientStop { position: 0; color: "#729bd6" }
                        GradientStop { position: 0.65; color: "#5c72bd" }
                        GradientStop { position: 1; color: "#5c72bd00" }
                    }
                }
                Rectangle {
                    width: 250; height: 250; radius: 125
                    x: parent.width - 510; y: 25
                    opacity: 0.26
                    gradient: Gradient {
                        GradientStop { position: 0; color: "#a28bd5" }
                        GradientStop { position: 1; color: "#a28bd500" }
                    }
                }
                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 28
                    spacing: 20
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 9
                        Text {
                            text: "Welcome to AERIS."
                            color: "#fbfcff"
                            font.pixelSize: 29
                            font.weight: Font.Light
                            font.letterSpacing: -0.8
                        }
                        Text {
                            text: "A thoughtful desktop. Your space, your pace."
                            color: "#c5cede"
                            font.pixelSize: 12
                            wrapMode: Text.WordWrap
                            Layout.fillWidth: true
                        }
                        Row {
                            spacing: 9
                            Rectangle {
                                radius: 9
                                color: "#e7edf8"
                                implicitWidth: openFilesLabel.implicitWidth + 26
                                implicitHeight: 32
                                Text {
                                    id: openFilesLabel
                                    anchors.centerIn: parent
                                    text: "Open Files  ↗"
                                    color: "#26364f"
                                    font.pixelSize: 11
                                    font.weight: Font.DemiBold
                                }
                                MouseArea {
                                    anchors.fill: parent
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: page.navigateRequested("Files")
                                }
                            }
                            Rectangle {
                                radius: 9
                                color: "#28ffffff"
                                border.color: "#35ffffff"
                                implicitWidth: settingsLabel.implicitWidth + 26
                                implicitHeight: 32
                                Text {
                                    id: settingsLabel
                                    anchors.centerIn: parent
                                    text: "Personalize"
                                    color: "#f3f5fa"
                                    font.pixelSize: 11
                                }
                                MouseArea {
                                    anchors.fill: parent
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: page.navigateRequested("Settings")
                                }
                            }
                        }
                    }
                    Rectangle {
                        Layout.preferredWidth: 116
                        Layout.preferredHeight: 116
                        radius: 27
                        color: "#435d86"
                        border.color: "#65ffffff"
                        gradient: Gradient {
                            GradientStop { position: 0; color: "#718db7" }
                            GradientStop { position: 1; color: "#344968" }
                        }
                        Column {
                            anchors.centerIn: parent
                            spacing: 3
                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: "✦"
                                color: "#ffffff"
                                font.pixelSize: 38
                            }
                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: "AERIS"
                                color: "#f6f8fc"
                                font.pixelSize: 12
                                font.weight: Font.Bold
                                font.letterSpacing: 2
                            }
                        }
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 14

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 132
                    radius: 20
                    color: page.glass
                    border.color: "#35ffffff"
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 17
                        spacing: 7
                        Text { text: "QUICK ACCESS"; color: "#a8b5c9"; font.pixelSize: 9; font.weight: Font.DemiBold; font.letterSpacing: 1.5 }
                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 12
                            Repeater {
                                model: [
                                    { name: "Files", glyph: "▣", tint: "#9dc9f7" },
                                    { name: "Browser", glyph: "◉", tint: "#a9e3df" },
                                    { name: "Store", glyph: "A", tint: "#dfc5ff" },
                                    { name: "Settings", glyph: "⚙", tint: "#d5dce9" }
                                ]
                                delegate: Item {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 76
                                    Column {
                                        anchors.centerIn: parent
                                        spacing: 7
                                        Rectangle {
                                            width: 42; height: 42; radius: 13
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            color: "#34435c"
                                            border.color: "#35ffffff"
                                            Text {
                                                anchors.centerIn: parent
                                                text: modelData.glyph
                                                color: modelData.tint
                                                font.pixelSize: 21
                                            }
                                        }
                                        Text {
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            text: modelData.name
                                            color: "#dce3ee"
                                            font.pixelSize: 10
                                        }
                                    }
                                    MouseArea {
                                        anchors.fill: parent
                                        cursorShape: Qt.PointingHandCursor
                                        onClicked: page.navigateRequested(modelData.name)
                                    }
                                }
                            }
                        }
                    }
                }

                Rectangle {
                    Layout.preferredWidth: 205
                    Layout.preferredHeight: 132
                    radius: 20
                    color: page.glass
                    border.color: "#35ffffff"
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 17
                        spacing: 6
                        Text { text: "TODAY"; color: "#a8b5c9"; font.pixelSize: 9; font.weight: Font.DemiBold; font.letterSpacing: 1.5 }
                        Text {
                            text: Qt.formatDate(page.currentTime, "d")
                            color: "#f5f7fb"
                            font.pixelSize: 37
                            font.weight: Font.Light
                        }
                        Text {
                            text: Qt.formatDate(page.currentTime, "MMMM yyyy")
                            color: "#c0cada"
                            font.pixelSize: 11
                        }
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                Text {
                    text: "YOUR APPS"
                    color: "#b6c0d0"
                    font.pixelSize: 10
                    font.weight: Font.DemiBold
                    font.letterSpacing: 1.6
                }
                Item { Layout.fillWidth: true }
                Text {
                    text: "Open an app"
                    color: "#8f9db3"
                    font.pixelSize: 10
                }
            }

            GridLayout {
                Layout.fillWidth: true
                columns: width >= 980 ? 3 : width >= 620 ? 2 : 1
                rowSpacing: 12
                columnSpacing: 12
                Repeater {
                    model: [
                        { name: "Files", glyph: "▣", detail: "Your folders and documents", tint: "#a9d2fa", base: "#426d9c" },
                        { name: "Browser", glyph: "◉", detail: "Explore the web preview", tint: "#a8e3df", base: "#367e80" },
                        { name: "Store", glyph: "A", detail: "Discover applications", tint: "#e3c9ff", base: "#76589e" },
                        { name: "Terminal", glyph: ">_", detail: "Command-line preview", tint: "#d0d7ff", base: "#505b87" },
                        { name: "Settings", glyph: "⚙", detail: "Make AERIS yours", tint: "#e1e6f0", base: "#59677f" },
                        { name: "About", glyph: "✦", detail: "The AERIS project", tint: "#d6e4ff", base: "#536e9a" }
                    ]
                    delegate: Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 82
                        radius: 17
                        color: appMouse.containsMouse ? "#c52c3b53" : "#8f1b2537"
                        border.color: appMouse.containsMouse ? "#65ffffff" : "#2bffffff"
                        Behavior on color { ColorAnimation { duration: 130 } }
                        RowLayout {
                            anchors.fill: parent
                            anchors.margins: 13
                            spacing: 12
                            Rectangle {
                                Layout.preferredWidth: 48
                                Layout.preferredHeight: 48
                                radius: 14
                                gradient: Gradient {
                                    GradientStop { position: 0; color: Qt.lighter(modelData.base, 1.28) }
                                    GradientStop { position: 1; color: modelData.base }
                                }
                                border.color: "#55ffffff"
                                Text {
                                    anchors.centerIn: parent
                                    text: modelData.glyph
                                    color: modelData.tint
                                    font.pixelSize: 22
                                }
                            }
                            ColumnLayout {
                                Layout.fillWidth: true
                                spacing: 4
                                Text { text: modelData.name; color: "#f0f3f8"; font.pixelSize: 12; font.weight: Font.DemiBold }
                                Text { text: modelData.detail; color: "#aebbd0"; font.pixelSize: 10; wrapMode: Text.WordWrap; Layout.fillWidth: true }
                            }
                            Text { text: "›"; color: "#9eabc0"; font.pixelSize: 21 }
                        }
                        MouseArea {
                            id: appMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: page.navigateRequested(modelData.name)
                        }
                        Accessible.role: Accessible.Button
                        Accessible.name: "Open " + modelData.name
                    }
                }
            }

            Text {
                Layout.fillWidth: true
                Layout.bottomMargin: 12
                text: "AERIS OS  •  A calmer desktop experience"
                color: "#7f8da4"
                font.pixelSize: 9
                horizontalAlignment: Text.AlignHCenter
            }
        }
    }
}

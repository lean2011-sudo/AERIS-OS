import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Window

ApplicationWindow {
    id: root
    width: 1440
    height: 900
    minimumWidth: 1024
    minimumHeight: 680
    visible: true
    visibility: Window.Maximized
    title: "AERIS Desktop"
    color: "#090d18"

    property string activePage: "Home"
    property bool launcherOpen: false
    property bool quickPanelOpen: false
    property bool settingsOpen: false
    property bool wifiEnabled: true
    property bool bluetoothEnabled: true
    property bool nightLightEnabled: false
    property var currentTime: new Date()
    property var appCatalog: [
        { name: "Files", glyph: "▣", color: "#78a9e8" },
        { name: "Browser", glyph: "◉", color: "#8db9dc" },
        { name: "Settings", glyph: "⚙", color: "#a8b4ce" },
        { name: "Terminal", glyph: ">_", color: "#8f9cf0" },
        { name: "Store", glyph: "◇", color: "#c5a5ef" },
        { name: "About", glyph: "✦", color: "#a9c5ff" }
    ]

    function showLauncher() {
        launcherOpen = !launcherOpen
        if (launcherOpen) {
            appSearch.text = ""
            appSearch.forceActiveFocus()
        }
    }

    function openPage(pageName) {
        activePage = pageName
        launcherOpen = false
        settingsOpen = pageName === "Settings"
    }

    Timer {
        interval: 1000
        repeat: true
        running: true
        triggeredOnStart: true
        onTriggered: root.currentTime = new Date()
    }

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#101a30" }
            GradientStop { position: 0.52; color: "#0a1020" }
            GradientStop { position: 1.0; color: "#080c16" }
        }
    }

    Rectangle {
        width: 650
        height: 650
        radius: 325
        x: parent.width * 0.48
        y: parent.height * 0.08
        opacity: 0.18
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#5379d9" }
            GradientStop { position: 1.0; color: "#5379d900" }
        }
    }

    Rectangle {
        width: 480
        height: 480
        radius: 240
        x: -180
        y: parent.height * 0.48
        opacity: 0.13
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#8c63d8" }
            GradientStop { position: 1.0; color: "#8c63d800" }
        }
    }

    // Top system bar
    Rectangle {
        id: topBar
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        height: 42
        color: "#a0152035"
        border.color: "#20ffffff"
        border.width: 1

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 22
            anchors.rightMargin: 22
            spacing: 18

            Text {
                text: "✦  AERIS"
                color: "#f4f6ff"
                font.pixelSize: 14
                font.weight: Font.DemiBold
            }

            Text {
                text: root.activePage
                color: "#aebbd2"
                font.pixelSize: 12
            }

            Item { Layout.fillWidth: true }

            Text {
                text: "◉  " + (root.wifiEnabled ? "Connected" : "Offline")
                color: "#b9c5d9"
                font.pixelSize: 11
            }

            Text {
                text: "◐  72%"
                color: "#b9c5d9"
                font.pixelSize: 11
            }

            Rectangle {
                radius: 9
                color: root.quickPanelOpen ? "#35445f" : "#18243a"
                border.color: "#35ffffff"
                Layout.preferredWidth: 112
                Layout.preferredHeight: 28

                Text {
                    anchors.centerIn: parent
                    text: Qt.formatDateTime(root.currentTime, "ddd, d MMM  •  hh:mm")
                    color: "#f2f5fc"
                    font.pixelSize: 11
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: root.quickPanelOpen = !root.quickPanelOpen
                }
            }
        }
    }

    // Desktop content
    Item {
        anchors.top: topBar.bottom
        anchors.bottom: dock.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.margins: 34

        ColumnLayout {
            anchors.left: parent.left
            anchors.top: parent.top
            spacing: 8

            Text {
                text: "Good afternoon."
                color: "#f5f7ff"
                font.pixelSize: 34
                font.weight: Font.Light
            }
            Text {
                text: "A calmer space to get things done."
                color: "#9eabc3"
                font.pixelSize: 14
            }
        }

        GridLayout {
            anchors.right: parent.right
            anchors.top: parent.top
            columns: 1
            rowSpacing: 12

            Rectangle {
                Layout.preferredWidth: 210
                Layout.preferredHeight: 112
                radius: 18
                color: "#a51b2940"
                border.color: "#28ffffff"
                Column {
                    anchors.fill: parent
                    anchors.margins: 16
                    spacing: 7
                    Text { text: "TODAY"; color: "#8fa4c5"; font.pixelSize: 10; font.letterSpacing: 1.4 }
                    Text { text: Qt.formatDate(root.currentTime, "dddd"); color: "#f3f6ff"; font.pixelSize: 20; font.weight: Font.Medium }
                    Text { text: Qt.formatDate(root.currentTime, "d MMMM yyyy"); color: "#aebbd1"; font.pixelSize: 11 }
                }
            }

            Rectangle {
                Layout.preferredWidth: 210
                Layout.preferredHeight: 94
                radius: 18
                color: "#a51b2940"
                border.color: "#28ffffff"
                Column {
                    anchors.fill: parent
                    anchors.margins: 16
                    spacing: 6
                    Text { text: "AERIS OS"; color: "#8fa4c5"; font.pixelSize: 10; font.letterSpacing: 1.4 }
                    Text { text: "Desktop 0.1"; color: "#f3f6ff"; font.pixelSize: 18; font.weight: Font.Medium }
                    Text { text: "Early development build"; color: "#aebbd1"; font.pixelSize: 10 }
                }
            }
        }

        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            width: Math.min(590, parent.width * 0.62)
            height: 220
            radius: 26
            color: "#a51b2940"
            border.color: "#30ffffff"

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 24
                spacing: 12

                RowLayout {
                    Text { text: "✦"; color: "#a9c5ff"; font.pixelSize: 20 }
                    Text { text: "Welcome to AERIS"; color: "#f2f5ff"; font.pixelSize: 18; font.weight: Font.Medium }
                    Item { Layout.fillWidth: true }
                    Rectangle {
                        radius: 8
                        color: "#243653"
                        width: 66
                        height: 24
                        Text { anchors.centerIn: parent; text: "PREVIEW"; color: "#bcd2ff"; font.pixelSize: 9; font.weight: Font.Bold }
                    }
                }

                Text {
                    Layout.fillWidth: true
                    text: "A fresh desktop, built around focus, clarity and control. This is the first interactive shell prototype."
                    color: "#aebbd1"
                    font.pixelSize: 13
                    wrapMode: Text.WordWrap
                }

                Item { Layout.fillHeight: true }

                RowLayout {
                    spacing: 10
                    Button {
                        text: "Explore apps  →"
                        onClicked: root.showLauncher()
                        background: Rectangle { radius: 10; color: "#dce7ff" }
                        contentItem: Text { text: parent.text; color: "#17243d"; font.pixelSize: 12; font.weight: Font.DemiBold; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                    }
                    Button {
                        text: "System settings"
                        onClicked: root.openPage("Settings")
                        background: Rectangle { radius: 10; color: "#263550"; border.color: "#3d557b" }
                        contentItem: Text { text: parent.text; color: "#e5edff"; font.pixelSize: 12; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                    }
                }
            }
        }

        // App launcher overlay
        Rectangle {
            visible: root.launcherOpen
            anchors.fill: parent
            radius: 24
            color: "#e60b1221"
            border.color: "#35ffffff"

            ColumnLayout {
                anchors.centerIn: parent
                width: Math.min(540, parent.width - 50)
                spacing: 18

                Text {
                    text: "Applications"
                    color: "#f5f7ff"
                    font.pixelSize: 26
                    font.weight: Font.Medium
                }
                TextField {
                    id: appSearch
                    Layout.fillWidth: true
                    placeholderText: "Search applications…"
                    color: "#f5f7ff"
                    placeholderTextColor: "#7f8da7"
                    background: Rectangle { radius: 12; color: "#25334d"; border.color: "#3d5274" }
                }
                GridLayout {
                    Layout.fillWidth: true
                    columns: 3
                    rowSpacing: 12
                    columnSpacing: 12

                    Repeater {
                        model: root.appCatalog.filter(function(app) {
                        return app.name.toLowerCase().indexOf(appSearch.text.trim().toLowerCase()) !== -1
                    })

                        delegate: Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 104
                            radius: 16
                            color: "#263550"
                            border.color: "#2cffffff"
                            Column {
                                anchors.centerIn: parent
                                spacing: 8
                                Text { anchors.horizontalCenter: parent.horizontalCenter; text: modelData.glyph; color: modelData.color; font.pixelSize: 27 }
                                Text { anchors.horizontalCenter: parent.horizontalCenter; text: modelData.name; color: "#e7edfa"; font.pixelSize: 11 }
                            }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: root.openPage(modelData.name)
                            }
                        }
                    }
                }
                Text {
                    Layout.fillWidth: true
                    visible: root.appCatalog.filter(function(app) {
                        return app.name.toLowerCase().indexOf(appSearch.text.trim().toLowerCase()) !== -1
                    }).length === 0
                    text: "No applications found"
                    color: "#9eacc4"
                    font.pixelSize: 12
                    horizontalAlignment: Text.AlignHCenter
                }
                Button {
                    Layout.alignment: Qt.AlignRight
                    text: "Close"
                    onClicked: root.launcherOpen = false
                }
            }
        }

        // Settings view
        Rectangle {
            visible: root.settingsOpen
            anchors.fill: parent
            radius: 24
            color: "#ed111a2b"
            border.color: "#35ffffff"

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 28
                spacing: 18

                RowLayout {
                    Text { text: "System Settings"; color: "#f4f6ff"; font.pixelSize: 25; font.weight: Font.Medium }
                    Item { Layout.fillWidth: true }
                    Button { text: "✕"; onClicked: root.settingsOpen = false }
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 18

                    Rectangle {
                        Layout.preferredWidth: 190
                        Layout.fillHeight: true
                        radius: 16
                        color: "#263550"
                        Column {
                            anchors.fill: parent
                            anchors.margins: 14
                            spacing: 14
                            Repeater {
                                model: ["Appearance", "Display", "Network", "Sound", "Bluetooth", "About"]
                                delegate: Text {
                                    text: modelData
                                    color: index === 0 ? "#d9e6ff" : "#9eacc4"
                                    font.pixelSize: 12
                                }
                            }
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        radius: 16
                        color: "#18243a"
                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 22
                            spacing: 16
                            Text { text: "Appearance"; color: "#f2f5ff"; font.pixelSize: 20 }
                            Text { text: "Make AERIS feel like yours."; color: "#9eacc4"; font.pixelSize: 12 }
                            RowLayout {
                                spacing: 12
                                Repeater {
                                    model: [
                                        { name: "Midnight", color: "#101a30" },
                                        { name: "Arctic", color: "#c5d7ed" },
                                        { name: "Violet", color: "#45356e" }
                                    ]
                                    delegate: Rectangle {
                                        Layout.preferredWidth: 112
                                        Layout.preferredHeight: 74
                                        radius: 12
                                        color: modelData.color
                                        border.color: "#65ffffff"
                                        Text { anchors.bottom: parent.bottom; anchors.left: parent.left; anchors.margins: 9; text: modelData.name; color: index === 1 ? "#17243d" : "#ffffff"; font.pixelSize: 11 }
                                    }
                                }
                            }
                            Item { Layout.fillHeight: true }
                            Text { text: "More settings will arrive as system services are implemented."; color: "#7f8da7"; font.pixelSize: 11; wrapMode: Text.WordWrap }
                        }
                    }
                }
            }
        }
    }

    // Bottom dock
    Rectangle {
        id: dock
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 18
        anchors.horizontalCenter: parent.horizontalCenter
        width: Math.min(540, parent.width - 40)
        height: 72
        radius: 22
        color: "#b51b2942"
        border.color: "#45ffffff"

        RowLayout {
            anchors.centerIn: parent
            spacing: 12

            Repeater {
                model: [
                    { name: "Home", glyph: "✦", tint: "#b7ccff" },
                    { name: "Files", glyph: "▣", tint: "#91b9ed" },
                    { name: "Browser", glyph: "◉", tint: "#8ed0d2" },
                    { name: "Store", glyph: "◇", tint: "#c5a5ef" },
                    { name: "Settings", glyph: "⚙", tint: "#c1cce0" }
                ]

                delegate: Rectangle {
                    Layout.preferredWidth: 48
                    Layout.preferredHeight: 48
                    radius: 14
                    color: mouse.containsMouse ? "#425575" : "#263550"
                    border.color: "#25ffffff"
                    Behavior on color { ColorAnimation { duration: 130 } }

                    Text {
                        anchors.centerIn: parent
                        text: modelData.glyph
                        color: modelData.tint
                        font.pixelSize: 23
                    }

                    MouseArea {
                        id: mouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: root.openPage(modelData.name)
                    }

                    ToolTip.visible: mouse.containsMouse
                    ToolTip.text: modelData.name
                    ToolTip.delay: 450
                }
            }

            Rectangle {
                Layout.preferredWidth: 1
                Layout.preferredHeight: 34
                color: "#4bffffff"
            }

            Rectangle {
                Layout.preferredWidth: 48
                Layout.preferredHeight: 48
                radius: 14
                color: "#34496c"
                Text { anchors.centerIn: parent; text: "⌘"; color: "#e4ecff"; font.pixelSize: 23 }
                ToolTip.visible: launcherMouse.containsMouse
                ToolTip.text: "App launcher"
                MouseArea { id: launcherMouse; anchors.fill: parent; hoverEnabled: true; onClicked: root.showLauncher() }
            }
        }
    }

    // Quick settings panel
    Rectangle {
        visible: root.quickPanelOpen
        anchors.top: topBar.bottom
        anchors.right: parent.right
        anchors.margins: 14
        width: 300
        height: 260
        radius: 22
        color: "#f01a2942"
        border.color: "#50ffffff"
        z: 20

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 18
            spacing: 12
            Text { text: "Quick settings"; color: "#f4f6ff"; font.pixelSize: 18; font.weight: Font.Medium }
            Switch { text: "Wi-Fi"; checked: root.wifiEnabled; onToggled: root.wifiEnabled = checked }
            Switch { text: "Bluetooth"; checked: root.bluetoothEnabled; onToggled: root.bluetoothEnabled = checked }
            Switch { text: "Night light"; checked: root.nightLightEnabled; onToggled: root.nightLightEnabled = checked }
            Item { Layout.fillHeight: true }
            Button { Layout.fillWidth: true; text: "Open Settings"; onClicked: { root.quickPanelOpen = false; root.openPage("Settings") } }
        }
    }

    Shortcut { sequence: "Meta+Space"; onActivated: root.showLauncher() }
    Shortcut { sequence: "Escape"; onActivated: { root.launcherOpen = false; root.quickPanelOpen = false; root.settingsOpen = false } }
}

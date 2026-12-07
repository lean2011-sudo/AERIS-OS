import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Window

ApplicationWindow {
    id: root
    objectName: "desktopWindow"
    width: 1280
    height: 800
    minimumWidth: 760
    minimumHeight: 560
    visible: true
    visibility: Window.Windowed
    title: "AERIS Desktop"
    color: "#090d18"

    property string activePage: "Home"
    property bool launcherOpen: false
    property bool quickPanelOpen: false
    property bool settingsOpen: false
    property bool wifiEnabled: true
    property bool bluetoothEnabled: true
    property bool nightLightEnabled: false
    property string pageBeforeSettings: "Home"
    property string settingsCategory: "Appearance"
    property string selectedTheme: "Midnight"
    property string appQuery: ""
    property date currentTime: new Date()
    property var appCatalog: [
        { name: "Files", glyph: "▣", color: "#78a9e8" },
        { name: "Browser", glyph: "◉", color: "#8db9dc" },
        { name: "Settings", glyph: "⚙", color: "#a8b4ce" },
        { name: "Terminal", glyph: ">_", color: "#8f9cf0" },
        { name: "Store", glyph: "◇", color: "#c5a5ef" },
        { name: "About", glyph: "✦", color: "#a9c5ff" }
    ]

    function filteredApps() {
        const query = appQuery.trim().toLocaleLowerCase()
        if (!query)
            return appCatalog
        return appCatalog.filter(function(app) {
            return app.name.toLocaleLowerCase().indexOf(query) !== -1
        })
    }

    function dockEntry(pageName) {
        for (let index = 0; index < dockItems.count; ++index) {
            const item = dockItems.itemAt(index)
            if (item && item.pageName === pageName)
                return item
        }
        return null
    }

    function settingsCategoryEntry(categoryName) {
        for (let index = 0; index < settingsCategories.count; ++index) {
            const item = settingsCategories.itemAt(index)
            if (item && item.categoryName === categoryName)
                return item
        }
        return null
    }

    function appearanceThemeEntry(themeName) {
        for (let index = 0; index < appearanceThemes.count; ++index) {
            const item = appearanceThemes.itemAt(index)
            if (item && item.themeName === themeName)
                return item
        }
        return null
    }

    function openPage(pageName) {
        if (pageName === "Settings" && !settingsOpen)
            pageBeforeSettings = activePage
        activePage = pageName
        launcherOpen = false
        settingsOpen = pageName === "Settings"
        quickPanelOpen = false
    }

    Timer {
        interval: 1000
        repeat: true
        running: true
        triggeredOnStart: true
        onTriggered: root.currentTime = new Date()
    }

    function closeSettings() {
        settingsOpen = false
        activePage = pageBeforeSettings
    }

    function toggleQuickPanel() {
        quickPanelOpen = !quickPanelOpen
        if (quickPanelOpen) {
            launcherOpen = false
            if (settingsOpen)
                closeSettings()
        }
    }

    function toggleLauncher() {
        launcherOpen = !launcherOpen
        if (launcherOpen) {
            quickPanelOpen = false
            if (settingsOpen)
                activePage = pageBeforeSettings
            settingsOpen = false
            appQuery = ""
        }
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
                    objectName: "systemClockText"
                    anchors.centerIn: parent
                    text: Qt.formatDateTime(root.currentTime, "ddd, d MMM  •  hh:mm")
                    color: "#f2f5fc"
                    font.pixelSize: 11
                }

                MouseArea {
                    objectName: "quickPanelToggle"
                    anchors.fill: parent
                    onClicked: root.toggleQuickPanel()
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
                        onClicked: root.toggleLauncher()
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
            visible: root.launcherOpen || opacity > 0.01
            enabled: root.launcherOpen
            opacity: root.launcherOpen ? 1 : 0
            scale: root.launcherOpen ? 1 : 0.97
            Behavior on opacity { NumberAnimation { duration: 180; easing.type: Easing.OutCubic } }
            Behavior on scale { NumberAnimation { duration: 220; easing.type: Easing.OutCubic } }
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
                    objectName: "launcherSearch"
                    Layout.fillWidth: true
                    placeholderText: "Search applications…"
                    text: root.appQuery
                    onTextEdited: root.appQuery = text
                    color: "#f5f7ff"
                    placeholderTextColor: "#7f8da7"
                    background: Rectangle { radius: 12; color: "#25334d"; border.color: "#3d5274" }
                    Keys.onEscapePressed: root.launcherOpen = false
                    Connections {
                        target: root
                        function onLauncherOpenChanged() {
                            if (root.launcherOpen)
                                Qt.callLater(function() { appSearch.forceActiveFocus() })
                        }
                        function onAppQueryChanged() {
                            if (appSearch.text !== root.appQuery)
                                appSearch.text = root.appQuery
                        }
                    }
                }
                GridLayout {
                    Layout.fillWidth: true
                    columns: 3
                    rowSpacing: 12
                    columnSpacing: 12

                    Repeater {
                        model: root.filteredApps()

                        delegate: Rectangle {
                            objectName: "launcherApp-" + modelData.name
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
                    objectName: "emptySearchResult"
                    Layout.fillWidth: true
                    visible: root.filteredApps().length === 0
                    text: "No applications match your search."
                    color: "#aebbd1"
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
            visible: root.settingsOpen || opacity > 0.01
            enabled: root.settingsOpen
            opacity: root.settingsOpen ? 1 : 0
            scale: root.settingsOpen ? 1 : 0.985
            Behavior on opacity { NumberAnimation { duration: 180; easing.type: Easing.OutCubic } }
            Behavior on scale { NumberAnimation { duration: 220; easing.type: Easing.OutCubic } }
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
                    Button { objectName: "settingsClose"; text: "✕"; onClicked: root.closeSettings() }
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
                                id: settingsCategories
                                model: ["Appearance", "Display", "Network", "Sound", "Bluetooth", "About"]
                                delegate: Rectangle {
                                    property string categoryName: modelData
                                    objectName: "settingsCategory-" + modelData
                                    width: parent.width
                                    height: 34
                                    radius: 8
                                    color: root.settingsCategory === modelData ? "#354967" : "transparent"
                                    Text {
                                        anchors.fill: parent
                                        anchors.leftMargin: 10
                                        verticalAlignment: Text.AlignVCenter
                                        text: modelData
                                        color: root.settingsCategory === modelData ? "#d9e6ff" : "#9eacc4"
                                        font.pixelSize: 12
                                    }
                                    MouseArea {
                                        anchors.fill: parent
                                        onClicked: root.settingsCategory = modelData
                                    }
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
                            Text { text: root.settingsCategory; color: "#f2f5ff"; font.pixelSize: 20 }
                            Text {
                                text: root.settingsCategory === "Appearance"
                                    ? "Make AERIS feel like yours."
                                    : root.settingsCategory + " preferences are a preview; system services are not connected yet."
                                color: "#9eacc4"
                                font.pixelSize: 12
                                wrapMode: Text.WordWrap
                                Layout.fillWidth: true
                            }
                            RowLayout {
                                spacing: 12
                                visible: root.settingsCategory === "Appearance"
                                Repeater {
                                    id: appearanceThemes
                                    model: [
                                        { name: "Midnight", color: "#101a30" },
                                        { name: "Arctic", color: "#c5d7ed" },
                                        { name: "Violet", color: "#45356e" }
                                    ]
                                    delegate: Rectangle {
                                        property string themeName: modelData.name
                                        objectName: "appearanceTheme-" + modelData.name
                                        Layout.preferredWidth: 112
                                        Layout.preferredHeight: 74
                                        radius: 12
                                        color: modelData.color
                                        border.color: root.selectedTheme === modelData.name ? "#c4d7ff" : "#65ffffff"
                                        border.width: root.selectedTheme === modelData.name ? 2 : 1
                                        Text { anchors.bottom: parent.bottom; anchors.left: parent.left; anchors.margins: 9; text: modelData.name; color: index === 1 ? "#17243d" : "#ffffff"; font.pixelSize: 11 }
                                        MouseArea {
                                            anchors.fill: parent
                                            onClicked: root.selectedTheme = modelData.name
                                        }
                                    }
                                }
                            }
                            Item { Layout.fillHeight: true }
                            Text {
                                text: root.settingsCategory === "Appearance"
                                    ? "Selected preview: " + root.selectedTheme + ". System-wide appearance integration is not connected yet."
                                    : "More settings will arrive as system services are implemented."
                                color: "#7f8da7"
                                font.pixelSize: 11
                                wrapMode: Text.WordWrap
                                Layout.fillWidth: true
                            }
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
                id: dockItems
                model: [
                    { name: "Home", glyph: "✦", tint: "#b7ccff" },
                    { name: "Files", glyph: "▣", tint: "#91b9ed" },
                    { name: "Browser", glyph: "◉", tint: "#8ed0d2" },
                    { name: "Store", glyph: "◇", tint: "#c5a5ef" },
                    { name: "Settings", glyph: "⚙", tint: "#c1cce0" }
                ]

                delegate: Rectangle {
                    property string pageName: modelData.name
                    objectName: "dockItem-" + modelData.name
                    Layout.preferredWidth: 48
                    Layout.preferredHeight: 48
                    radius: 14
                    color: mouse.containsMouse ? "#425575" : "#263550"
                    border.color: "#25ffffff"
                    Behavior on color { ColorAnimation { duration: 130 } }
                    scale: mouse.containsMouse ? 1.08 : 1
                    Behavior on scale { NumberAnimation { duration: 140; easing.type: Easing.OutCubic } }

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
                objectName: "launcherButton"
                Layout.preferredWidth: 48
                Layout.preferredHeight: 48
                radius: 14
                color: "#34496c"
                Text { anchors.centerIn: parent; text: "⌘"; color: "#e4ecff"; font.pixelSize: 23 }
                ToolTip.visible: launcherMouse.containsMouse
                ToolTip.text: "App launcher"
                MouseArea { id: launcherMouse; anchors.fill: parent; hoverEnabled: true; onClicked: root.toggleLauncher() }
            }
        }
    }

    // Quick settings panel
    Rectangle {
        visible: root.quickPanelOpen || opacity > 0.01
        enabled: root.quickPanelOpen
        opacity: root.quickPanelOpen ? 1 : 0
        scale: root.quickPanelOpen ? 1 : 0.96
        transformOrigin: Item.TopRight
        Behavior on opacity { NumberAnimation { duration: 160; easing.type: Easing.OutCubic } }
        Behavior on scale { NumberAnimation { duration: 200; easing.type: Easing.OutCubic } }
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
            Switch { objectName: "quickWifiSwitch"; text: "Wi-Fi"; checked: root.wifiEnabled; onToggled: root.wifiEnabled = checked }
            Switch { objectName: "quickBluetoothSwitch"; text: "Bluetooth"; checked: root.bluetoothEnabled; onToggled: root.bluetoothEnabled = checked }
            Switch { objectName: "quickNightLightSwitch"; text: "Night light"; checked: root.nightLightEnabled; onToggled: root.nightLightEnabled = checked }
            Item { Layout.fillHeight: true }
            Button {
                objectName: "quickOpenSettings"
                Layout.fillWidth: true
                text: "Open Settings"
                onClicked: { root.quickPanelOpen = false; root.openPage("Settings") }
            }
        }
    }

    Shortcut { sequence: "Meta+Space"; onActivated: root.toggleLauncher() }
    Shortcut { sequence: "Ctrl+Space"; onActivated: root.toggleLauncher() }
    Shortcut { sequence: "Escape"; onActivated: { if (root.settingsOpen) root.closeSettings(); root.launcherOpen = false; root.quickPanelOpen = false } }
}

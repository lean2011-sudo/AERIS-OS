import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Window
import "pages" as Pages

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
    property var availablePages: ["Home", "Files", "Browser", "Store", "Terminal", "About"]
    property var appCatalog: [
        { name: "Files", glyph: "F", color: "#78a9e8" },
        { name: "Browser", glyph: "B", color: "#8db9dc" },
        { name: "Settings", glyph: "S", color: "#a8b4ce" },
        { name: "Terminal", glyph: ">_", color: "#8f9cf0" },
        { name: "Store", glyph: "A", color: "#c5a5ef" },
        { name: "About", glyph: "?", color: "#a9c5ff" }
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

    function launcherEntry(appName) {
        for (let index = 0; index < launcherItems.count; ++index) {
            const item = launcherItems.itemAt(index)
            if (item && item.appName === appName)
                return item
        }
        return null
    }

    function pageComponentFor(pageName) {
        switch (pageName) {
        case "Files": return filesPageComponent
        case "Browser": return browserPageComponent
        case "Store": return storePageComponent
        case "Terminal": return terminalPageComponent
        case "About": return aboutPageComponent
        default: return homePageComponent
        }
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
        if (pageName !== "Settings" && availablePages.indexOf(pageName) === -1)
            return
        if (pageName === "Settings" && !settingsOpen)
            pageBeforeSettings = activePage
        activePage = pageName
        launcherOpen = false
        settingsOpen = pageName === "Settings"
        quickPanelOpen = false
    }

    Component {
        id: homePageComponent
        Pages.HomePage {
            currentTime: root.currentTime
            onNavigateRequested: function(pageName) { root.openPage(pageName) }
        }
    }
    Component { id: filesPageComponent; Pages.FilesPage {} }
    Component { id: browserPageComponent; Pages.BrowserPage {} }
    Component { id: storePageComponent; Pages.StorePage {} }
    Component { id: terminalPageComponent; Pages.TerminalPage {} }
    Component {
        id: aboutPageComponent
        Pages.AboutPage {
            onNavigateRequested: function(pageName) { root.openPage(pageName) }
        }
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
                objectName: "homeNavigationButton"
                activeFocusOnTab: true
                Keys.onReturnPressed: root.openPage("Home")
                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.openPage("Home")
                }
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

    // Main page viewport and overlays
    Item {
        anchors.top: topBar.bottom
        anchors.bottom: dock.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.margins: 24
        clip: true

        Loader {
            id: pageLoader
            objectName: "pageLoader"
            anchors.fill: parent
            visible: root.activePage !== "Settings"
            sourceComponent: root.pageComponentFor(root.activePage)
            opacity: 1
            onSourceComponentChanged: {
                opacity = 0
                pageFadeIn.restart()
            }
            NumberAnimation {
                id: pageFadeIn
                target: pageLoader
                property: "opacity"
                to: 1
                duration: 180
                easing.type: Easing.OutCubic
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
                    focus: root.launcherOpen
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
                        id: launcherItems
                        model: root.filteredApps()

                        delegate: Rectangle {
                            property string appName: modelData.name
                            objectName: "launcherApp-" + modelData.name
                            activeFocusOnTab: true
                            Accessible.role: Accessible.Button
                            Accessible.name: "Open " + modelData.name
                            Keys.onReturnPressed: root.openPage(modelData.name)
                            Keys.onSpacePressed: root.openPage(modelData.name)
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
                    ColumnLayout {
                        spacing: 3
                        Text { text: "Settings"; color: "#f4f6ff"; font.pixelSize: 24; font.weight: Font.Medium }
                        Text { text: "Personalize this shell preview"; color: "#93a2bd"; font.pixelSize: 10 }
                    }
                    Item { Layout.fillWidth: true }
                    Rectangle {
                        radius: 8
                        color: "#302b3e"
                        border.color: "#65517d"
                        implicitWidth: settingsPreviewLabel.implicitWidth + 18
                        implicitHeight: 28
                        Text { id: settingsPreviewLabel; anchors.centerIn: parent; text: "PREVIEW ONLY"; color: "#dfc9ff"; font.pixelSize: 9; font.weight: Font.DemiBold }
                    }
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
                                    activeFocusOnTab: true
                                    Accessible.role: Accessible.Button
                                    Accessible.name: "Open " + modelData + " settings preview"
                                    Keys.onReturnPressed: root.settingsCategory = categoryName
                                    Keys.onSpacePressed: root.settingsCategory = categoryName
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
                                        activeFocusOnTab: true
                                        Accessible.role: Accessible.Button
                                        Accessible.name: "Select " + modelData.name + " appearance preview"
                                        Keys.onReturnPressed: root.selectedTheme = modelData.name
                                        Keys.onSpacePressed: root.selectedTheme = modelData.name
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
                    { name: "Home", glyph: "H", tint: "#b7ccff" },
                    { name: "Files", glyph: "F", tint: "#91b9ed" },
                    { name: "Browser", glyph: "B", tint: "#8ed0d2" },
                    { name: "Store", glyph: "S", tint: "#c5a5ef" },
                    { name: "Terminal", glyph: ">_", tint: "#9ca8ff" },
                    { name: "About", glyph: "?", tint: "#a9c5ff" },
                    { name: "Settings", glyph: "⚙", tint: "#c1cce0" }
                ]

                delegate: Rectangle {
                    property string pageName: modelData.name
                    objectName: "dockItem-" + modelData.name
                    activeFocusOnTab: true
                    Accessible.role: Accessible.Button
                    Accessible.name: "Open " + modelData.name
                    Keys.onReturnPressed: root.openPage(pageName)
                    Keys.onSpacePressed: root.openPage(pageName)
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
                activeFocusOnTab: true
                Accessible.role: Accessible.Button
                Accessible.name: "Open application launcher"
                Keys.onReturnPressed: root.toggleLauncher()
                Keys.onSpacePressed: root.toggleLauncher()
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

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
    title: "AERIS"
    color: "transparent"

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
    property string selectedLockScreen: "Classic"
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

    // macOS-inspired desktop wallpaper: deep graphite with restrained aurora light.
    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#d9111827" }
            GradientStop { position: 0.46; color: "#d9101522" }
            GradientStop { position: 1.0; color: "#d9090d16" }
        }
    }

    Rectangle {
        width: 760; height: 760; radius: 380
        x: parent.width * 0.42; y: -parent.height * 0.12
        opacity: 0.22
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#4778b8" }
            GradientStop { position: 0.48; color: "#31558d55" }
            GradientStop { position: 1.0; color: "#31558d00" }
        }
    }

    Rectangle {
        width: 560; height: 560; radius: 280
        x: -parent.width * 0.16; y: parent.height * 0.42
        opacity: 0.18
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#8061b7" }
            GradientStop { position: 1.0; color: "#8061b700" }
        }
    }

    Rectangle {
        width: 420; height: 420; radius: 210
        x: parent.width * 0.72; y: parent.height * 0.58
        opacity: 0.10
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#4b9eaa" }
            GradientStop { position: 1.0; color: "#4b9eaa00" }
        }
    }

    // Translucent macOS-style menu bar.
    Rectangle {
        id: topBar
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        height: 34
        color: "#e610141d"
        border.color: "#24ffffff"
        border.width: 1

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 22
            anchors.rightMargin: 18
            spacing: 18

            Text {
                text: "✦"
                color: "#f5f7fb"
                font.pixelSize: 16
                font.weight: Font.DemiBold
            }

            Text {
                text: "AERIS"
                color: "#f5f7fb"
                font.pixelSize: 13
                font.weight: Font.Bold
                objectName: "homeNavigationButton"
                activeFocusOnTab: true
                Keys.onReturnPressed: root.openPage("Home")
                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.openPage("Home")
                }
            }

            RowLayout {
                spacing: 15
                Text { text: root.activePage; color: "#f5f7fb"; font.pixelSize: 12; font.weight: Font.DemiBold }
                Text { text: "File"; color: "#d5dce8"; font.pixelSize: 11 }
                Text { text: "Edit"; color: "#d5dce8"; font.pixelSize: 11 }
                Text { text: "View"; color: "#d5dce8"; font.pixelSize: 11 }
                Text { text: "Window"; color: "#d5dce8"; font.pixelSize: 11 }
                Text { text: "Help"; color: "#d5dce8"; font.pixelSize: 11 }
            }

            Item { Layout.fillWidth: true }

            Text {
                text: "●"
                color: root.wifiEnabled ? "#72d6a0" : "#8993a5"
                font.pixelSize: 9
            }

            Text {
                text: root.wifiEnabled ? "Connected" : "Offline"
                color: "#d0d7e4"
                font.pixelSize: 11
            }

            Text {
                text: "◐  72%"
                color: "#d0d7e4"
                font.pixelSize: 11
            }

            Rectangle {
                radius: 7
                color: root.quickPanelOpen ? "#354052" : "transparent"
                Layout.preferredWidth: 154
                Layout.preferredHeight: 28

                Text {
                    objectName: "systemClockText"
                    anchors.centerIn: parent
                    text: Qt.formatDateTime(root.currentTime, "ddd, d MMM  •  hh:mm")
                    color: "#f5f7fb"
                    font.pixelSize: 11
                    font.weight: Font.Medium
                }

                MouseArea {
                    objectName: "quickPanelToggle"
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: parent.color = "#253247"
                    onExited: if (!root.quickPanelOpen) parent.color = "transparent"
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
        anchors.margins: 30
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
                                model: ["General", "Appearance", "Lock Screen", "Desktop & Dock", "Display", "Network", "Sound", "Keyboard", "Bluetooth", "About"]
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
                                    ? "Choose the atmosphere of your AERIS desktop."
                                    : root.settingsCategory === "Lock Screen"
                                        ? "Create a calm, personal welcome when your device wakes."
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
                            ColumnLayout {
                                visible: root.settingsCategory === "Lock Screen"
                                Layout.fillWidth: true
                                spacing: 12
                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 150
                                    radius: 16
                                    clip: true
                                    gradient: Gradient {
                                        GradientStop { position: 0; color: "#0a3b91" }
                                        GradientStop { position: 0.55; color: "#1267d8" }
                                        GradientStop { position: 1; color: "#061b55" }
                                    }
                                    Rectangle {
                                        width: 220; height: 220; radius: 110
                                        x: parent.width - 170; y: -90
                                        opacity: 0.55
                                        gradient: Gradient {
                                            GradientStop { position: 0; color: "#a7d8ff" }
                                            GradientStop { position: 1; color: "#a7d8ff00" }
                                        }
                                    }
                                    Column {
                                        anchors.centerIn: parent
                                        spacing: 5
                                        Text {
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            text: Qt.formatDate(root.currentTime, "dddd, d MMMM")
                                            color: "#d7eaff"
                                            font.pixelSize: 11
                                        }
                                        Text {
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            text: root.selectedLockScreen === "Words"
                                                ? Qt.formatDateTime(root.currentTime, "hh:mm").replace(":", "  ")
                                                : Qt.formatDateTime(root.currentTime, "hh:mm")
                                            color: "#ffffff"
                                            font.pixelSize: root.selectedLockScreen === "Stacked" ? 37 : 43
                                            font.weight: Font.Light
                                            font.letterSpacing: root.selectedLockScreen === "Stacked" ? 4 : -1
                                        }
                                        Text {
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            text: "AERIS  •  LOCK SCREEN PREVIEW"
                                            color: "#c5dcf8"
                                            font.pixelSize: 8
                                            font.letterSpacing: 1.4
                                        }
                                    }
                                }
                                Text { text: "LAYOUT & TYPOGRAPHY"; color: "#9eacc4"; font.pixelSize: 9; font.weight: Font.DemiBold; font.letterSpacing: 1.2 }
                                RowLayout {
                                    Layout.fillWidth: true
                                    spacing: 8
                                    Repeater {
                                        model: ["Classic", "Stacked", "Words"]
                                        delegate: Rectangle {
                                            Layout.fillWidth: true
                                            Layout.preferredHeight: 66
                                            radius: 11
                                            color: root.selectedLockScreen === modelData ? "#315a91" : "#263550"
                                            border.color: root.selectedLockScreen === modelData ? "#a8d4ff" : "#3bffffff"
                                            Column {
                                                anchors.centerIn: parent
                                                spacing: 4
                                                Text {
                                                    anchors.horizontalCenter: parent.horizontalCenter
                                                    text: modelData === "Words" ? "twelve" : modelData === "Stacked" ? "12\n00" : "12:00"
                                                    color: "#ffffff"
                                                    font.pixelSize: modelData === "Stacked" ? 16 : 19
                                                    horizontalAlignment: Text.AlignHCenter
                                                }
                                                Text {
                                                    anchors.horizontalCenter: parent.horizontalCenter
                                                    text: modelData
                                                    color: "#c6d6ec"
                                                    font.pixelSize: 9
                                                }
                                            }
                                            MouseArea {
                                                anchors.fill: parent
                                                onClicked: root.selectedLockScreen = modelData
                                            }
                                        }
                                    }
                                }
                                Text {
                                    text: "This changes the AERIS preview only. Native login-screen integration will be added with the desktop session."
                                    color: "#7f8da7"
                                    font.pixelSize: 10
                                    wrapMode: Text.WordWrap
                                    Layout.fillWidth: true
                                }
                            }
                            Item { Layout.fillHeight: true }
                            Text {
                                text: root.settingsCategory === "Appearance"
                                    ? "Selected preview: " + root.selectedTheme + ". System-wide appearance integration is not connected yet."
                                    : root.settingsCategory === "Lock Screen"
                                        ? "Selected layout: " + root.selectedLockScreen + ". Native lock-screen integration is not connected yet."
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

    // Floating glass dock, inspired by the macOS Dock.
    Rectangle {
        id: dock
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 16
        anchors.horizontalCenter: parent.horizontalCenter
        width: Math.min(610, parent.width - 36)
        height: 76
        radius: 23
        color: "#d91b2230"
        border.color: "#55ffffff"
        border.width: 1

        Rectangle {
            anchors.fill: parent
            anchors.topMargin: 1
            anchors.leftMargin: 1
            anchors.rightMargin: 1
            height: 1
            radius: parent.radius
            color: "#24ffffff"
        }

        RowLayout {
            anchors.centerIn: parent
            spacing: 8

            Repeater {
                id: dockItems
                model: [
                    { name: "Home", glyph: "⌂", tint: "#f4f6fb", base: "#596b87" },
                    { name: "Files", glyph: "▣", tint: "#ffffff", base: "#3979b9" },
                    { name: "Browser", glyph: "◉", tint: "#ffffff", base: "#4b9eaa" },
                    { name: "Store", glyph: "A", tint: "#ffffff", base: "#8865b8" },
                    { name: "Terminal", glyph: ">_", tint: "#ffffff", base: "#343d50" },
                    { name: "About", glyph: "✦", tint: "#ffffff", base: "#5575a8" },
                    { name: "Settings", glyph: "⚙", tint: "#f7f8fb", base: "#68758a" }
                ]

                delegate: Rectangle {
                    property string pageName: modelData.name
                    objectName: "dockItem-" + modelData.name
                    activeFocusOnTab: true
                    Accessible.role: Accessible.Button
                    Accessible.name: "Open " + modelData.name
                    Keys.onReturnPressed: root.openPage(pageName)
                    Keys.onSpacePressed: root.openPage(pageName)
                    Layout.preferredWidth: 50
                    Layout.preferredHeight: 50
                    radius: 14
                    color: "transparent"
                    scale: mouse.containsMouse ? 1.18 : 1
                    transformOrigin: Item.Bottom
                    Behavior on scale { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }

                    Rectangle {
                        anchors.fill: parent
                        anchors.margins: 1
                        radius: 12
                        gradient: Gradient {
                            GradientStop { position: 0.0; color: Qt.lighter(modelData.base, 1.32) }
                            GradientStop { position: 1.0; color: modelData.base }
                        }
                        border.color: "#60ffffff"
                    }

                    Text {
                        anchors.centerIn: parent
                        text: modelData.glyph
                        color: modelData.tint
                        font.pixelSize: modelData.name === "Terminal" ? 19 : 25
                        font.weight: Font.Medium
                    }

                    Rectangle {
                        visible: root.activePage === modelData.name
                        width: 4; height: 4; radius: 2
                        color: "#e9edf5"
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottom: parent.bottom
                        anchors.bottomMargin: -5
                    }

                    MouseArea {
                        id: mouse
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: root.openPage(modelData.name)
                    }

                    ToolTip.visible: mouse.containsMouse
                    ToolTip.text: modelData.name
                    ToolTip.delay: 350
                }
            }

            Rectangle {
                Layout.preferredWidth: 1
                Layout.preferredHeight: 42
                color: "#48ffffff"
            }

            Rectangle {
                objectName: "launcherButton"
                activeFocusOnTab: true
                Accessible.role: Accessible.Button
                Accessible.name: "Open application launcher"
                Keys.onReturnPressed: root.toggleLauncher()
                Keys.onSpacePressed: root.toggleLauncher()
                Layout.preferredWidth: 54
                Layout.preferredHeight: 54
                radius: 15
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#637da7" }
                    GradientStop { position: 1.0; color: "#34435f" }
                }
                border.color: "#65ffffff"
                Text { anchors.centerIn: parent; text: "⌘"; color: "#f4f6fb"; font.pixelSize: 25 }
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
        color: "#f01b2536"
        border.color: "#65ffffff"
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

import QtQuick
import QtTest
import "../../qml" as Desktop

TestCase {
    name: "DesktopInteractions"

    Desktop.Main {
        id: desktop
        visible: true
    }

    function init() {
        desktop.launcherOpen = false
        desktop.quickPanelOpen = false
        desktop.closeSettings()
        desktop.activePage = "Home"
        desktop.appQuery = ""
        desktop.settingsCategory = "Appearance"
        desktop.selectedTheme = "Midnight"
        desktop.wifiEnabled = true
        desktop.bluetoothEnabled = true
        desktop.nightLightEnabled = false
    }

    function typeText(text) {
        for (var index = 0; index < text.length; ++index) {
            keyClick(text.charAt(index))
        }
    }

    function test_launcher_search_and_escape() {
        var launcher = findChild(desktop, "launcherButton")
        verify(launcher !== null)
        mouseClick(launcher)
        tryCompare(desktop, "launcherOpen", true)

        var search = findChild(desktop, "launcherSearch")
        verify(search !== null)
        desktop.requestActivate()
        tryVerify(function() { return search.activeFocus })
        typeText("browser")
        tryCompare(desktop, "appQuery", "browser")
        compare(desktop.filteredApps().length, 1)
        compare(desktop.filteredApps()[0].name, "Browser")

        keyClick(Qt.Key_A, Qt.ControlModifier)
        typeText("no-such-app")
        tryCompare(desktop, "appQuery", "no-such-app")
        var emptyResult = findChild(desktop, "emptySearchResult")
        verify(emptyResult !== null)
        tryVerify(function() { return emptyResult.visible })

        keyClick(Qt.Key_Escape)
        tryCompare(desktop, "launcherOpen", false)
    }

    function test_launcher_opens_the_selected_page() {
        var launcher = findChild(desktop, "launcherButton")
        verify(launcher !== null)
        mouseClick(launcher)
        tryCompare(desktop, "launcherOpen", true)
        var storeApp = desktop.launcherEntry("Store")
        verify(storeApp !== null)
        mouseClick(storeApp)
        tryCompare(desktop, "activePage", "Store")
        compare(desktop.launcherOpen, false)
    }

    function test_dock_navigation_and_home_return() {
        var pageNames = ["Files", "Browser", "Store", "Terminal", "About"]
        var objectNames = ["filesPage", "browserPage", "storePage", "terminalPage", "aboutPage"]
        var loader = findChild(desktop, "pageLoader")
        verify(loader !== null)
        for (var index = 0; index < pageNames.length; ++index) {
            var item = desktop.dockEntry(pageNames[index])
            verify(item !== null)
            mouseClick(item)
            tryCompare(desktop, "activePage", pageNames[index])
            tryVerify(function() { return loader.item !== null && loader.item.objectName === objectNames[index] })
        }

        var settingsDockItem = desktop.dockEntry("Settings")
        verify(settingsDockItem !== null)
        mouseClick(settingsDockItem)
        tryCompare(desktop, "settingsOpen", true)
        var closeSettings = findChild(desktop, "settingsClose")
        verify(closeSettings !== null)
        mouseClick(closeSettings)
        tryCompare(desktop, "activePage", "About")

        var homeButton = findChild(desktop, "homeNavigationButton")
        verify(homeButton !== null)
        mouseClick(homeButton)
        tryCompare(desktop, "activePage", "Home")
        tryVerify(function() { return loader.item !== null && loader.item.objectName === "homePage" })
        var openFiles = findChild(loader.item, "homeOpenFiles")
        verify(openFiles !== null)
        mouseClick(openFiles)
        tryCompare(desktop, "activePage", "Files")
    }

    function test_files_preview_navigation_and_search() {
        var filesDockItem = desktop.dockEntry("Files")
        verify(filesDockItem !== null)
        mouseClick(filesDockItem)
        var loader = findChild(desktop, "pageLoader")
        verify(loader !== null)
        tryVerify(function() { return loader.item !== null && loader.item.objectName === "filesPage" })
        var filesPage = loader.item
        var documents = null
        tryVerify(function() {
            documents = filesPage.entryItem("Documents")
            return documents !== null
        })
        mouseClick(documents)
        tryCompare(filesPage, "currentFolder", "Documents")
        compare(filesPage.filteredEntries().length, 2)
        filesPage.selectSidebarFolder("Home")
        var filesSearch = findChild(filesPage, "filesSearch")
        verify(filesSearch !== null)
        desktop.requestActivate()
        filesSearch.forceActiveFocus()
        tryVerify(function() { return filesSearch.activeFocus })
        typeText("Welcome")
        tryCompare(filesPage, "searchText", "Welcome")
        compare(filesPage.filteredEntries().length, 1)
        filesPage.searchText = "not-in-samples"
        compare(filesPage.filteredEntries().length, 0)
    }

    function test_store_categories_filter_sample_catalog() {
        var storeDockItem = desktop.dockEntry("Store")
        verify(storeDockItem !== null)
        mouseClick(storeDockItem)
        var loader = findChild(desktop, "pageLoader")
        tryVerify(function() { return loader.item !== null && loader.item.objectName === "storePage" })
        var storePage = loader.item
        var creative = storePage.categoryItem("Creative")
        verify(creative !== null)
        mouseClick(creative)
        compare(storePage.selectedCategory, "Creative")
        compare(storePage.filteredApps().length, 2)
        var storeSearch = findChild(storePage, "storeSearch")
        verify(storeSearch !== null)
        desktop.requestActivate()
        storeSearch.forceActiveFocus()
        tryVerify(function() { return storeSearch.activeFocus })
        typeText("pixel")
        tryCompare(storePage, "searchText", "pixel")
        compare(storePage.filteredApps().length, 1)
        compare(storePage.filteredApps()[0].name, "Pixel Studio")
    }

    function test_browser_filters_only_local_samples() {
        var browserDockItem = desktop.dockEntry("Browser")
        verify(browserDockItem !== null)
        mouseClick(browserDockItem)
        var loader = findChild(desktop, "pageLoader")
        tryVerify(function() { return loader.item !== null && loader.item.objectName === "browserPage" })
        var browserPage = loader.item
        compare(browserPage.filteredSamples().length, 3)
        var address = findChild(browserPage, "browserAddress")
        verify(address !== null)
        desktop.requestActivate()
        address.forceActiveFocus()
        tryVerify(function() { return address.activeFocus })
        typeText("privacy")
        tryCompare(browserPage, "query", "privacy")
        compare(browserPage.filteredSamples().length, 1)
        compare(browserPage.filteredSamples()[0].title, "Privacy and previews")
    }

    function test_terminal_preview_never_executes_host_commands() {
        var terminalDockItem = desktop.dockEntry("Terminal")
        verify(terminalDockItem !== null)
        mouseClick(terminalDockItem)
        var loader = findChild(desktop, "pageLoader")
        tryVerify(function() { return loader.item !== null && loader.item.objectName === "terminalPage" })
        var terminalPage = loader.item
        terminalPage.runPreviewCommand("ls")
        compare(terminalPage.lines[terminalPage.lines.length - 1].text,
                "Preview only: this command is not executed. Type help to see available preview commands.")
        terminalPage.runPreviewCommand("clear")
        compare(terminalPage.lines.length, 0)
    }

    function test_settings_category_theme_and_return_page() {
        desktop.openPage("Files")
        var clockToggle = findChild(desktop, "quickPanelToggle")
        verify(clockToggle !== null)
        mouseClick(clockToggle)
        tryCompare(desktop, "quickPanelOpen", true)
        var openSettingsButton = findChild(desktop, "quickOpenSettings")
        verify(openSettingsButton !== null)
        mouseClick(openSettingsButton)
        tryCompare(desktop, "settingsOpen", true)

        var networkCategory = desktop.settingsCategoryEntry("Network")
        verify(networkCategory !== null)
        mouseClick(networkCategory)
        compare(desktop.settingsCategory, "Network")

        var appearanceCategory = desktop.settingsCategoryEntry("Appearance")
        verify(appearanceCategory !== null)
        mouseClick(appearanceCategory)
        var arcticTheme = desktop.appearanceThemeEntry("Arctic")
        verify(arcticTheme !== null)
        tryVerify(function() { return arcticTheme.visible && arcticTheme.width > 0 })
        mouseClick(arcticTheme)
        compare(desktop.selectedTheme, "Arctic")

        var closeButton = findChild(desktop, "settingsClose")
        verify(closeButton !== null)
        mouseClick(closeButton)
        tryCompare(desktop, "settingsOpen", false)
        compare(desktop.activePage, "Files")
    }

    function test_quick_settings_switch_and_dock() {
        var clockToggle = findChild(desktop, "quickPanelToggle")
        verify(clockToggle !== null)
        mouseClick(clockToggle)
        tryCompare(desktop, "quickPanelOpen", true)

        var wifiSwitch = findChild(desktop, "quickWifiSwitch")
        verify(wifiSwitch !== null)
        mouseClick(wifiSwitch,
                   wifiSwitch.indicator.x + wifiSwitch.indicator.width / 2,
                   wifiSwitch.indicator.y + wifiSwitch.indicator.height / 2)
        tryCompare(desktop, "wifiEnabled", false)

        var filesItem = desktop.dockEntry("Files")
        verify(filesItem !== null)
        mouseClick(filesItem)
        tryCompare(desktop, "activePage", "Files")
        compare(desktop.quickPanelOpen, false)
    }

    function test_clock_format_and_updates() {
        var clockText = findChild(desktop, "systemClockText")
        verify(clockText !== null)
        desktop.currentTime = new Date(2026, 0, 2, 3, 4, 0)
        verify(clockText.text.indexOf("03:04") !== -1)

        var before = desktop.currentTime.getTime()
        wait(1200)
        verify(desktop.currentTime.getTime() > before)
    }
}

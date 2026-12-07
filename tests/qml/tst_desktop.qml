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

    function typeText(item, text) {
        for (var index = 0; index < text.length; ++index) {
            var code = text.charCodeAt(index)
            var key = code >= 97 && code <= 122 ? Qt.Key_A + code - 97 : code
            keyClick(item, key)
        }
    }

    function test_launcher_search_and_escape() {
        var launcher = findChild(desktop, "launcherButton")
        verify(launcher !== null)
        mouseClick(launcher)
        tryCompare(desktop, "launcherOpen", true)

        var search = findChild(desktop, "launcherSearch")
        verify(search !== null)
        tryVerify(function() { return search.focus })
        typeText(search, "browser")
        tryCompare(desktop, "appQuery", "browser")
        compare(desktop.filteredApps().length, 1)
        compare(desktop.filteredApps()[0].name, "Browser")

        keyClick(search, Qt.Key_A, Qt.ControlModifier)
        typeText(search, "no-such-app")
        tryCompare(desktop, "appQuery", "no-such-app")
        var emptyResult = findChild(desktop, "emptySearchResult")
        verify(emptyResult !== null)
        tryVerify(function() { return emptyResult.visible })

        keyClick(search, Qt.Key_Escape)
        tryCompare(desktop, "launcherOpen", false)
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

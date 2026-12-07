import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: page
    objectName: "storePage"
    property string selectedCategory: "All apps"
    property string searchText: ""
    property string selectedApp: ""
    property var categories: ["All apps", "Productivity", "Creative", "Development", "Utilities"]
    property var appCatalog: [
        { name: "Notes", category: "Productivity", glyph: "▤", summary: "A quiet space for quick notes.", publisher: "AERIS sample catalog" },
        { name: "Calendar", category: "Productivity", glyph: "▦", summary: "Keep a simple view of your schedule.", publisher: "AERIS sample catalog" },
        { name: "Sketchbook", category: "Creative", glyph: "✎", summary: "A canvas for visual ideas.", publisher: "AERIS sample catalog" },
        { name: "Pixel Studio", category: "Creative", glyph: "▧", summary: "Create small pixel art studies.", publisher: "AERIS sample catalog" },
        { name: "Code Editor", category: "Development", glyph: "</>", summary: "An editor concept for code projects.", publisher: "AERIS sample catalog" },
        { name: "System Monitor", category: "Utilities", glyph: "◌", summary: "A concept for viewing system activity.", publisher: "AERIS sample catalog" }
    ]

    function filteredApps() {
        const query = searchText.trim().toLocaleLowerCase()
        return appCatalog.filter(function(app) {
            const categoryMatch = selectedCategory === "All apps" || app.category === selectedCategory
            const queryMatch = !query || app.name.toLocaleLowerCase().indexOf(query) !== -1
                || app.summary.toLocaleLowerCase().indexOf(query) !== -1
            return categoryMatch && queryMatch
        })
    }

    function selectCategory(categoryName) {
        if (categories.indexOf(categoryName) !== -1)
            selectedCategory = categoryName
    }

    function categoryItem(categoryName) {
        for (let index = 0; index < categoryRepeater.count; ++index) {
            const item = categoryRepeater.itemAt(index)
            if (item && item.categoryName === categoryName)
                return item
        }
        return null
    }

    function appItem(appName) {
        for (let index = 0; index < appRepeater.count; ++index) {
            const item = appRepeater.itemAt(index)
            if (item && item.appName === appName)
                return item
        }
        return null
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 22
        spacing: 16

        RowLayout {
            Layout.fillWidth: true
            ColumnLayout {
                spacing: 4
                Text { text: "App Store"; color: "#f4f6ff"; font.pixelSize: 26; font.weight: Font.Medium }
                Text { text: "A curated catalog concept · no packages are installed"; color: "#93a2bd"; font.pixelSize: 11 }
            }
            Item { Layout.fillWidth: true }
            TextField {
                objectName: "storeSearch"
                Layout.preferredWidth: Math.min(300, parent.width * 0.42)
                placeholderText: "Search sample apps"
                Accessible.name: "Search app catalog"
                text: page.searchText
                onTextEdited: page.searchText = text
                color: "#f4f6ff"
                placeholderTextColor: "#8190aa"
                background: Rectangle { radius: 10; color: "#1c2940"; border.color: "#354a6b" }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 34
            radius: 9
            color: "#302b3e"
            border.color: "#65517d"
            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 12
                spacing: 8
                Text { text: "PREVIEW"; color: "#dfc9ff"; font.pixelSize: 9; font.weight: Font.Bold; font.letterSpacing: 0.8 }
                Text { text: "This catalog contains examples only. Install, update and payment actions are not connected."; color: "#c6b8d7"; font.pixelSize: 10; Layout.fillWidth: true; elide: Text.ElideRight }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 16

            Rectangle {
                Layout.preferredWidth: Math.min(185, parent.width * 0.27)
                Layout.fillHeight: true
                radius: 15
                color: "#8d1a2840"
                border.color: "#24ffffff"
                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 10
                    spacing: 6
                    Text { text: "CATEGORIES"; color: "#8296b8"; font.pixelSize: 9; font.letterSpacing: 1.2; Layout.leftMargin: 8; Layout.bottomMargin: 4 }
                    Repeater {
                        id: categoryRepeater
                        model: page.categories
                        delegate: Rectangle {
                            property string categoryName: modelData
                            objectName: "storeCategory-" + modelData.replace(" ", "")
                            Layout.fillWidth: true
                            Layout.preferredHeight: 36
                            radius: 8
                            activeFocusOnTab: true
                            Keys.onReturnPressed: page.selectCategory(modelData)
                            Keys.onSpacePressed: page.selectCategory(modelData)
                            color: page.selectedCategory === modelData ? "#354967" : "transparent"
                            Text { anchors.left: parent.left; anchors.leftMargin: 10; anchors.verticalCenter: parent.verticalCenter; text: modelData; color: page.selectedCategory === modelData ? "#e5edff" : "#a4b2c9"; font.pixelSize: 11 }
                            MouseArea { anchors.fill: parent; onClicked: page.selectCategory(modelData) }
                            Accessible.role: Accessible.Button
                            Accessible.name: "Show " + modelData
                        }
                    }
                    Item { Layout.fillHeight: true }
                    Text { text: page.filteredApps().length + " sample apps"; color: "#7788a3"; font.pixelSize: 9; Layout.leftMargin: 8 }
                }
            }

            ScrollView {
                Layout.fillWidth: true
                Layout.fillHeight: true
                contentWidth: availableWidth
                clip: true

                GridLayout {
                    id: appGrid
                    width: parent.width
                    columns: width >= 820 ? 3 : width >= 560 ? 2 : 1
                    rowSpacing: 12
                    columnSpacing: 12
                    Repeater {
                        id: appRepeater
                        model: page.filteredApps()
                        delegate: Rectangle {
                            property string appName: modelData.name
                            objectName: "storeApp-" + modelData.name.replace(" ", "")
                            Layout.fillWidth: true
                            Layout.preferredHeight: 178
                            radius: 16
                            color: "#a51b2940"
                            border.color: page.selectedApp === modelData.name ? "#819bc4" : "#30ffffff"
                            ColumnLayout {
                                anchors.fill: parent
                                anchors.margins: 16
                                spacing: 9
                                RowLayout {
                                    Layout.fillWidth: true
                                    Rectangle {
                                        Layout.preferredWidth: 42
                                        Layout.preferredHeight: 42
                                        radius: 12
                                        color: "#34496c"
                                        Text { anchors.centerIn: parent; text: modelData.glyph; color: "#d2e0fa"; font.pixelSize: 17 }
                                    }
                                    Item { Layout.fillWidth: true }
                                    Text { text: modelData.category; color: "#91a7cb"; font.pixelSize: 9 }
                                }
                                Text { text: modelData.name; color: "#eff3ff"; font.pixelSize: 14; font.weight: Font.Medium }
                                Text { Layout.fillWidth: true; Layout.fillHeight: true; text: modelData.summary; color: "#9eabc3"; font.pixelSize: 10; wrapMode: Text.WordWrap; verticalAlignment: Text.AlignTop }
                                Button {
                                    objectName: "storeDetails-" + modelData.name.replace(" ", "")
                                    Layout.fillWidth: true
                                    text: page.selectedApp === modelData.name ? "Preview selected" : "View preview details"
                                    onClicked: page.selectedApp = modelData.name
                                }
                            }
                        }
                    }
                    Text {
                        objectName: "storeEmptyState"
                        visible: page.filteredApps().length === 0
                        Layout.fillWidth: true
                        Layout.columnSpan: appGrid.columns
                        text: "No sample apps match this search."
                        color: "#9eabc3"
                        horizontalAlignment: Text.AlignHCenter
                        font.pixelSize: 12
                    }
                }
            }
        }
    }
}

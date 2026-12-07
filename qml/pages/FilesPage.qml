import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: page
    objectName: "filesPage"
    property string currentFolder: "Home"
    property string searchText: ""
    property string selectedEntry: ""
    property var previewTree: ({
        "Home": [
            { name: "Documents", kind: "Folder", glyph: "▰", detail: "4 items" },
            { name: "Downloads", kind: "Folder", glyph: "▰", detail: "2 items" },
            { name: "Pictures", kind: "Folder", glyph: "▰", detail: "3 items" },
            { name: "Projects", kind: "Folder", glyph: "▰", detail: "2 items" },
            { name: "Welcome.txt", kind: "Preview file", glyph: "▤", detail: "AERIS sample document" }
        ],
        "Documents": [
            { name: "Getting started.txt", kind: "Preview file", glyph: "▤", detail: "Text preview · 2 KB" },
            { name: "Meeting notes.txt", kind: "Preview file", glyph: "▤", detail: "Text preview · 1 KB" }
        ],
        "Downloads": [
            { name: "Sample archive.zip", kind: "Preview file", glyph: "▤", detail: "Archive preview · 8 MB" },
            { name: "Image sample.png", kind: "Preview file", glyph: "▤", detail: "Image preview · 1.2 MB" }
        ],
        "Pictures": [
            { name: "Landscape.jpg", kind: "Preview file", glyph: "▧", detail: "Image preview · 3.4 MB" },
            { name: "Workspace.png", kind: "Preview file", glyph: "▧", detail: "Image preview · 920 KB" },
            { name: "Sketch.png", kind: "Preview file", glyph: "▧", detail: "Image preview · 640 KB" }
        ],
        "Projects": [
            { name: "AERIS", kind: "Folder", glyph: "▰", detail: "3 items" },
            { name: "Ideas.txt", kind: "Preview file", glyph: "▤", detail: "Text preview · 1 KB" }
        ],
        "AERIS": [
            { name: "README.preview", kind: "Preview file", glyph: "▤", detail: "Preview only" },
            { name: "Design notes.txt", kind: "Preview file", glyph: "▤", detail: "Preview only" }
        ]
    })

    function filteredEntries() {
        const entries = previewTree[currentFolder] || []
        const query = searchText.trim().toLocaleLowerCase()
        if (!query)
            return entries
        return entries.filter(function(entry) {
            return entry.name.toLocaleLowerCase().indexOf(query) !== -1
                || entry.kind.toLocaleLowerCase().indexOf(query) !== -1
        })
    }

    function entryItem(entryName) {
        for (let index = 0; index < fileList.count; ++index) {
            const item = fileList.itemAtIndex(index)
            if (item && item.entryName === entryName)
                return item
        }
        return null
    }

    function openFolder(folderName) {
        if (folderName === "..") {
            currentFolder = currentFolder === "AERIS" ? "Projects" : "Home"
            selectedEntry = ""
            return
        }
        const entry = (previewTree[currentFolder] || []).find(function(item) { return item.name === folderName })
        if (entry && entry.kind === "Folder" && previewTree[entry.name]) {
            currentFolder = entry.name
            searchText = ""
            selectedEntry = ""
        } else {
            selectedEntry = folderName
        }
    }

    function selectSidebarFolder(folderName) {
        if (previewTree[folderName]) {
            currentFolder = folderName
            searchText = ""
            selectedEntry = ""
        }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 14

        RowLayout {
            Layout.fillWidth: true
            ColumnLayout {
                spacing: 4
                Text { text: "Files"; color: "#f4f6ff"; font.pixelSize: 26; font.weight: Font.Medium }
                Text { text: "Sample folders and files · preview only"; color: "#93a2bd"; font.pixelSize: 11 }
            }
            Item { Layout.fillWidth: true }
            Rectangle {
                radius: 9
                color: "#302b3e"
                border.color: "#65517d"
                implicitWidth: previewBadge.implicitWidth + 18
                implicitHeight: 28
                Text { id: previewBadge; anchors.centerIn: parent; text: "NO REAL FILE ACCESS"; color: "#dfc9ff"; font.pixelSize: 9; font.weight: Font.DemiBold; font.letterSpacing: 0.6 }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 12
            Button {
                objectName: "filesUpButton"
                text: "‹"
                enabled: page.currentFolder !== "Home"
                Accessible.name: "Go to parent folder"
                onClicked: page.openFolder("..")
            }
            Text {
                objectName: "filesBreadcrumb"
                Layout.fillWidth: true
                text: page.currentFolder === "Home" ? "Home" : "Home  /  " + (page.currentFolder === "AERIS" ? "Projects  /  AERIS" : page.currentFolder)
                color: "#c5d2e8"
                font.pixelSize: 12
                verticalAlignment: Text.AlignVCenter
            }
            TextField {
                objectName: "filesSearch"
                Layout.preferredWidth: Math.min(300, parent.width * 0.4)
                placeholderText: "Search sample items"
                Accessible.name: "Search sample files"
                text: page.searchText
                onTextEdited: page.searchText = text
                color: "#f4f6ff"
                placeholderTextColor: "#8190aa"
                background: Rectangle { radius: 10; color: "#1c2940"; border.color: "#354a6b" }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 14

            Rectangle {
                Layout.preferredWidth: Math.min(190, parent.width * 0.28)
                Layout.fillHeight: true
                radius: 15
                color: "#8d1a2840"
                border.color: "#24ffffff"
                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 10
                    spacing: 5
                    Text { text: "LOCATIONS"; color: "#8296b8"; font.pixelSize: 9; font.letterSpacing: 1.2; Layout.leftMargin: 8; Layout.bottomMargin: 4 }
                    Repeater {
                        model: ["Home", "Documents", "Downloads", "Pictures", "Projects"]
                        delegate: Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 36
                            radius: 8
                            activeFocusOnTab: true
                            Keys.onReturnPressed: page.selectSidebarFolder(modelData)
                            Keys.onSpacePressed: page.selectSidebarFolder(modelData)
                            color: page.currentFolder === modelData ? "#354967" : "transparent"
                            Text { anchors.left: parent.left; anchors.leftMargin: 10; anchors.verticalCenter: parent.verticalCenter; text: modelData; color: page.currentFolder === modelData ? "#e5edff" : "#a4b2c9"; font.pixelSize: 11 }
                            MouseArea { anchors.fill: parent; onClicked: page.selectSidebarFolder(modelData) }
                            Accessible.role: Accessible.Button
                            Accessible.name: "Open sample folder " + modelData
                        }
                    }
                    Item { Layout.fillHeight: true }
                    Text { text: "Locations are built-in examples."; color: "#7788a3"; font.pixelSize: 9; wrapMode: Text.WordWrap; Layout.fillWidth: true; Layout.leftMargin: 8 }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                radius: 15
                color: "#78182438"
                border.color: "#24ffffff"
                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 12
                    spacing: 6
                    RowLayout {
                        Layout.fillWidth: true
                        Layout.leftMargin: 10
                        Layout.rightMargin: 12
                        Layout.preferredHeight: 28
                        Text { text: "NAME"; color: "#8296b8"; font.pixelSize: 9; Layout.fillWidth: true }
                        Text { text: "TYPE"; color: "#8296b8"; font.pixelSize: 9; Layout.preferredWidth: 105 }
                    }
                    Rectangle { Layout.fillWidth: true; height: 1; color: "#28ffffff" }
                    ListView {
                        id: fileList
                        objectName: "filesList"
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        clip: true
                        model: page.filteredEntries()
                        keyNavigationEnabled: true
                        currentIndex: -1
                        delegate: Rectangle {
                            property string entryName: modelData.name
                            objectName: "fileEntry-" + modelData.name
                            width: fileList.width
                            height: 48
                            radius: 8
                            activeFocusOnTab: true
                            Accessible.role: Accessible.Button
                            Accessible.name: modelData.name + ", " + modelData.kind
                            Keys.onReturnPressed: page.openFolder(modelData.name)
                            Keys.onSpacePressed: page.openFolder(modelData.name)
                            color: page.selectedEntry === modelData.name ? "#354967" : rowMouse.containsMouse ? "#263550" : "transparent"
                            RowLayout {
                                anchors.fill: parent
                                anchors.leftMargin: 10
                                anchors.rightMargin: 12
                                spacing: 10
                                Text { text: modelData.glyph; color: modelData.kind === "Folder" ? "#8eb6ee" : "#aebbd1"; font.pixelSize: 17 }
                                Text { text: modelData.name; color: "#e5edff"; font.pixelSize: 11; Layout.fillWidth: true; elide: Text.ElideRight }
                                Text { text: modelData.kind; color: "#9baac2"; font.pixelSize: 10; Layout.preferredWidth: 105; elide: Text.ElideRight }
                                Text { text: modelData.detail; color: "#788aa6"; font.pixelSize: 9; Layout.preferredWidth: 120; elide: Text.ElideRight }
                            }
                            MouseArea {
                                id: rowMouse
                                anchors.fill: parent
                                hoverEnabled: true
                                onClicked: {
                                    fileList.currentIndex = index
                                    page.selectedEntry = modelData.name
                                    page.openFolder(modelData.name)
                                }
                            }
                        }
                        Keys.onReturnPressed: {
                            const item = fileList.itemAtIndex(fileList.currentIndex)
                            if (item)
                                page.openFolder(item.entryName)
                        }
                    }
                    Text {
                        objectName: "filesEmptyState"
                        visible: fileList.count === 0
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        text: "No sample items match this search."
                        color: "#9eabc3"
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        font.pixelSize: 12
                    }
                }
            }
        }
    }
}

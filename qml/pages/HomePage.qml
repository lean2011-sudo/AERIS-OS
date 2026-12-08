import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: page
    objectName: "homePage"
    property date currentTime: new Date()
    property string searchQuery: ""
    property string selectedCategory: "All apps"
    signal navigateRequested(string pageName)

    readonly property var catalog: [
        { name: "Files", glyph: "▣", detail: "Browse your files", category: "Productivity", tint: "#b9dcff", base: "#3979b9" },
        { name: "Browser", glyph: "◉", detail: "Explore the web", category: "Productivity", tint: "#b8f1e8", base: "#278b8a" },
        { name: "Settings", glyph: "⚙", detail: "Personalize AERIS", category: "Productivity", tint: "#edf1f8", base: "#65748e" },
        { name: "Terminal", glyph: ">_", detail: "Command line preview", category: "Development", tint: "#d4dcff", base: "#485b9b" },
        { name: "Store", glyph: "A", detail: "Discover applications", category: "Productivity", tint: "#e5d0ff", base: "#7957a8" },
        { name: "About", glyph: "✦", detail: "About this system", category: "Development", tint: "#e0eaff", base: "#526f9f" }
    ]

    function filteredApps() {
        const query = searchQuery.trim().toLocaleLowerCase()
        return catalog.filter(function(app) {
            const matchesQuery = !query || app.name.toLocaleLowerCase().indexOf(query) !== -1
                || app.detail.toLocaleLowerCase().indexOf(query) !== -1
            const matchesCategory = selectedCategory === "All apps" || app.category === selectedCategory
            return matchesQuery && matchesCategory
        })
    }

    Rectangle {
        anchors.fill: parent
        color: "transparent"
    }

    // Deep blue, luminous wallpaper inspired by the reference video.
    Rectangle {
        anchors.fill: parent
        z: -2
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#071b52" }
            GradientStop { position: 0.48; color: "#073b9d" }
            GradientStop { position: 1.0; color: "#061a4b" }
        }
        opacity: 0.46
    }
    Rectangle {
        width: Math.min(parent.width * 0.78, 760)
        height: width
        radius: width / 2
        x: parent.width * 0.27
        y: -parent.height * 0.53
        opacity: 0.44
        z: -1
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#3d8cff" }
            GradientStop { position: 0.38; color: "#1258d9" }
            GradientStop { position: 0.78; color: "#073b9d" }
            GradientStop { position: 1.0; color: "#073b9d00" }
        }
    }
    Rectangle {
        width: Math.min(parent.width * 0.68, 640)
        height: width
        radius: width / 2
        x: -parent.width * 0.26
        y: parent.height * 0.22
        opacity: 0.30
        z: -1
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#24baff" }
            GradientStop { position: 0.52; color: "#1268ed" }
            GradientStop { position: 1.0; color: "#1268ed00" }
        }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.leftMargin: 30
        anchors.rightMargin: 30
        anchors.topMargin: 18
        anchors.bottomMargin: 12
        spacing: 14

        RowLayout {
            Layout.fillWidth: true
            Text {
                text: "AERIS"
                color: "#f7faff"
                font.pixelSize: 12
                font.weight: Font.Bold
                font.letterSpacing: 2.4
            }
            Text {
                text: " / "
                color: "#a9c7f5"
                font.pixelSize: 12
            }
            Text {
                text: "Home"
                color: "#dceaff"
                font.pixelSize: 12
            }
            Item { Layout.fillWidth: true }
            Text {
                text: Qt.formatDateTime(page.currentTime, "dddd, d MMMM")
                color: "#c5d8f6"
                font.pixelSize: 11
            }
        }

        ColumnLayout {
            Layout.alignment: Qt.AlignHCenter
            Layout.fillWidth: true
            Layout.topMargin: 6
            spacing: 6
            Text {
                Layout.alignment: Qt.AlignHCenter
                text: "Your space."
                color: "#ffffff"
                font.pixelSize: 31
                font.weight: Font.Light
                font.letterSpacing: -0.8
            }
            Text {
                Layout.alignment: Qt.AlignHCenter
                text: "Everything you need, beautifully within reach."
                color: "#c9ddfa"
                font.pixelSize: 11
            }
        }

        Rectangle {
            Layout.alignment: Qt.AlignHCenter
            Layout.fillWidth: true
            Layout.maximumWidth: 610
            Layout.preferredHeight: 48
            radius: 15
            color: "#b51b3767"
            border.color: "#8ac5ffff"
            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 16
                anchors.rightMargin: 14
                spacing: 10
                Text { text: "⌕"; color: "#dcecff"; font.pixelSize: 24 }
                TextField {
                    id: homeSearch
                    objectName: "homeAppSearch"
                    Layout.fillWidth: true
                    placeholderText: "Search apps and settings"
                    text: page.searchQuery
                    onTextEdited: page.searchQuery = text
                    color: "#ffffff"
                    placeholderTextColor: "#b6ccef"
                    font.pixelSize: 13
                    background: Item {}
                    Keys.onEscapePressed: { text = ""; page.searchQuery = "" }
                }
                Text { text: "⌘  K"; color: "#b6ccef"; font.pixelSize: 10 }
            }
        }

        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            Layout.fillWidth: true
            spacing: 8
            Repeater {
                model: ["All apps", "Productivity", "Development", "Multimedia", "Games"]
                delegate: Rectangle {
                    property bool availableCategory: modelData === "All apps" || modelData === "Productivity" || modelData === "Development"
                    radius: 13
                    implicitWidth: categoryLabel.implicitWidth + 24
                    implicitHeight: 28
                    color: page.selectedCategory === modelData ? "#edf5ff" : "#562d69a0"
                    border.color: page.selectedCategory === modelData ? "#ffffff" : "#4dffffff"
                    opacity: availableCategory ? 1 : 0.65
                    Text {
                        id: categoryLabel
                        anchors.centerIn: parent
                        text: modelData
                        color: page.selectedCategory === modelData ? "#153b70" : "#e2efff"
                        font.pixelSize: 10
                        font.weight: page.selectedCategory === modelData ? Font.DemiBold : Font.Normal
                    }
                    MouseArea {
                        anchors.fill: parent
                        enabled: availableCategory
                        cursorShape: enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
                        onClicked: page.selectedCategory = modelData
                    }
                    ToolTip.visible: categoryMouse.containsMouse && !availableCategory
                    ToolTip.text: "Category coming later"
                    MouseArea {
                        id: categoryMouse
                        anchors.fill: parent
                        hoverEnabled: true
                        enabled: !availableCategory
                    }
                }
            }
        }

        GridLayout {
            Layout.alignment: Qt.AlignHCenter
            Layout.fillWidth: true
            Layout.maximumWidth: 720
            columns: width >= 650 ? 3 : 2
            rowSpacing: 14
            columnSpacing: 14

            Repeater {
                id: homeApps
                model: page.filteredApps()
                delegate: Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 112
                    radius: 19
                    color: appMouse.containsMouse ? "#c52c5e9d" : "#9b102b60"
                    border.color: appMouse.containsMouse ? "#b4dcffff" : "#4cffffff"
                    Behavior on color { ColorAnimation { duration: 130 } }
                    Behavior on border.color { ColorAnimation { duration: 130 } }
                    scale: appMouse.containsMouse ? 1.025 : 1
                    Behavior on scale { NumberAnimation { duration: 140; easing.type: Easing.OutCubic } }

                    ColumnLayout {
                        anchors.centerIn: parent
                        spacing: 8
                        Rectangle {
                            Layout.alignment: Qt.AlignHCenter
                            width: 48
                            height: 48
                            radius: 15
                            gradient: Gradient {
                                GradientStop { position: 0; color: Qt.lighter(modelData.base, 1.38) }
                                GradientStop { position: 1; color: modelData.base }
                            }
                            border.color: "#75ffffff"
                            Text {
                                anchors.centerIn: parent
                                text: modelData.glyph
                                color: modelData.tint
                                font.pixelSize: 24
                                font.weight: Font.Medium
                            }
                        }
                        Text {
                            Layout.alignment: Qt.AlignHCenter
                            text: modelData.name
                            color: "#ffffff"
                            font.pixelSize: 11
                            font.weight: Font.DemiBold
                        }
                        Text {
                            Layout.alignment: Qt.AlignHCenter
                            text: modelData.detail
                            color: "#c5d8f4"
                            font.pixelSize: 9
                        }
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
            visible: page.filteredApps().length === 0
            Layout.fillWidth: true
            text: "No apps found. Try another search."
            color: "#e4efff"
            font.pixelSize: 12
            horizontalAlignment: Text.AlignHCenter
        }

        Item { Layout.fillHeight: true; Layout.minimumHeight: 2 }

        RowLayout {
            Layout.fillWidth: true
            spacing: 12
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 92
                radius: 17
                color: "#8f102b60"
                border.color: "#42ffffff"
                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 15
                    spacing: 12
                    Rectangle {
                        width: 42; height: 42; radius: 13
                        color: "#3767a5"
                        Text { anchors.centerIn: parent; text: "☼"; color: "#fff2c2"; font.pixelSize: 25 }
                    }
                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 4
                        Text { text: "Weather"; color: "#ffffff"; font.pixelSize: 12; font.weight: Font.DemiBold }
                        Text { text: "Weather service is not connected yet"; color: "#c5d8f4"; font.pixelSize: 10; wrapMode: Text.WordWrap; Layout.fillWidth: true }
                    }
                    Text { text: "›"; color: "#dceaff"; font.pixelSize: 22 }
                }
            }
            Rectangle {
                Layout.preferredWidth: 190
                Layout.preferredHeight: 92
                radius: 17
                color: "#8f102b60"
                border.color: "#42ffffff"
                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 14
                    spacing: 4
                    Text { text: "TODAY"; color: "#b9d4f7"; font.pixelSize: 9; font.letterSpacing: 1.2 }
                    Text { text: Qt.formatDate(page.currentTime, "d MMMM"); color: "#ffffff"; font.pixelSize: 17; font.weight: Font.Light }
                    Text { text: Qt.formatDate(page.currentTime, "yyyy"); color: "#c5d8f4"; font.pixelSize: 10 }
                }
            }
        }
    }
}

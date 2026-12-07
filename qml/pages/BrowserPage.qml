import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: page
    objectName: "browserPage"
    property string query: ""
    property var samples: [
        { title: "AERIS desktop overview", host: "aeris.local-preview", summary: "A local sample page describing this desktop prototype." },
        { title: "Keyboard navigation guide", host: "help.local-preview", summary: "A sample guide to the shell's launcher and dock navigation." },
        { title: "Privacy and previews", host: "docs.local-preview", summary: "A local explanation of which preview features are not connected." }
    ]

    function filteredSamples() {
        const value = query.trim().toLocaleLowerCase()
        if (!value)
            return samples
        return samples.filter(function(sample) {
            return sample.title.toLocaleLowerCase().indexOf(value) !== -1
                || sample.summary.toLocaleLowerCase().indexOf(value) !== -1
                || sample.host.toLocaleLowerCase().indexOf(value) !== -1
        })
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 22
        spacing: 14

        RowLayout {
            Layout.fillWidth: true
            ColumnLayout {
                spacing: 4
                Text { text: "Browser"; color: "#f4f6ff"; font.pixelSize: 26; font.weight: Font.Medium }
                Text { text: "Local browsing concept · network access is not connected"; color: "#93a2bd"; font.pixelSize: 11 }
            }
            Item { Layout.fillWidth: true }
            Rectangle {
                radius: 9
                color: "#302b3e"
                border.color: "#65517d"
                implicitWidth: localBadge.implicitWidth + 18
                implicitHeight: 28
                Text { id: localBadge; anchors.centerIn: parent; text: "OFFLINE PREVIEW"; color: "#dfc9ff"; font.pixelSize: 9; font.weight: Font.DemiBold; font.letterSpacing: 0.6 }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 54
            radius: 14
            color: "#a51b2940"
            border.color: "#30ffffff"
            RowLayout {
                anchors.fill: parent
                anchors.margins: 9
                spacing: 8
                Button { text: "‹"; enabled: false; Accessible.name: "Back (preview only)" }
                Button { text: "›"; enabled: false; Accessible.name: "Forward (preview only)" }
                TextField {
                    id: browserAddress
                    objectName: "browserAddress"
                    Layout.fillWidth: true
                    placeholderText: "Search local sample pages"
                    Accessible.name: "Search local browser samples"
                    text: page.query
                    onTextEdited: page.query = text
                    color: "#f4f6ff"
                    placeholderTextColor: "#8190aa"
                    background: Rectangle { radius: 9; color: "#1c2940"; border.color: "#354a6b" }
                }
                Button { text: "Search"; onClicked: page.query = browserAddress.text }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            radius: 18
            color: "#78182438"
            border.color: "#24ffffff"
            ScrollView {
                anchors.fill: parent
                anchors.margins: 20
                contentWidth: availableWidth
                clip: true
                ColumnLayout {
                    width: parent.width
                    spacing: 14
                    Text { text: "AERIS Sample Pages"; color: "#edf2ff"; font.pixelSize: 21; font.weight: Font.Medium }
                    Text { Layout.fillWidth: true; text: "These cards are bundled examples. The address field filters this local list and does not send requests to the internet."; color: "#9eabc3"; font.pixelSize: 11; wrapMode: Text.WordWrap }
                    Repeater {
                        model: page.filteredSamples()
                        delegate: Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 92
                            radius: 13
                            color: "#a51b2940"
                            border.color: "#26ffffff"
                            ColumnLayout {
                                anchors.fill: parent
                                anchors.margins: 15
                                spacing: 5
                                Text { text: modelData.title; color: "#d8e5fb"; font.pixelSize: 13; font.weight: Font.Medium }
                                Text { text: modelData.host; color: "#91a7cb"; font.pixelSize: 10 }
                                Text { text: modelData.summary; color: "#9eabc3"; font.pixelSize: 10; wrapMode: Text.WordWrap; Layout.fillWidth: true }
                            }
                        }
                    }
                    Text { objectName: "browserEmptyState"; visible: page.filteredSamples().length === 0; Layout.fillWidth: true; text: "No local sample pages match this search."; color: "#9eabc3"; horizontalAlignment: Text.AlignHCenter; font.pixelSize: 12 }
                }
            }
        }
    }
}

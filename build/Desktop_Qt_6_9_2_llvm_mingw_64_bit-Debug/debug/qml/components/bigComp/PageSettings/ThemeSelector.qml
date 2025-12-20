import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15

Item {
    id: root

    implicitWidth: mainRow.implicitWidth
    implicitHeight: mainRow.implicitHeight

    property var appTheme
    property int currentIndex: 0
    signal selected(int index)

    property var themesPreview: [
        { primary: "#FF3B30", bg: "#F5F5F5", name: "Стандарт" },
        { primary: "#42A5F5", bg: "#E3F2FD", name: "Океан" },
        { primary: "#4CAF50", bg: "#E8F5E9", name: "Ліс" },
        { primary: "#FF9800", bg: "#FFF3E0", name: "Захід" },
        { primary: "#9C27B0", bg: "#F3E5F5", name: "Магія" },
        { primary: "#FBC02D", bg: "#FFF9C4", name: "Лимон" }
    ]

    RowLayout {
        id: mainRow
        anchors.centerIn: parent
        spacing: 24

        Repeater {
            model: root.themesPreview

            delegate: ColumnLayout {
                spacing: 8

                Rectangle {
                    width: 60
                    height: 60
                    radius: 30
                    color: modelData.bg

                    border.color: (root.currentIndex === index) ? (appTheme ? appTheme.primary : "#000") : "#E0E0E0"
                    border.width: (root.currentIndex === index) ? 3 : 1

                    Rectangle {
                        width: 24; height: 24; radius: 12
                        color: modelData.primary
                        anchors.centerIn: parent
                    }

                    Text {
                        anchors.centerIn: parent
                        text: "✓"
                        color: "white"
                        font.bold: true
                        visible: root.currentIndex === index
                        style: Text.Outline
                        styleColor: "#888"
                    }

                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.selected(index)
                    }
                }

                Text {
                    text: modelData.name
                    font.pixelSize: 12
                    color: (root.currentIndex === index) ? (appTheme ? appTheme.textMain : "#000") : (appTheme ? appTheme.textSecondary : "#888")
                    Layout.alignment: Qt.AlignHCenter
                }
            }
        }
    }
}

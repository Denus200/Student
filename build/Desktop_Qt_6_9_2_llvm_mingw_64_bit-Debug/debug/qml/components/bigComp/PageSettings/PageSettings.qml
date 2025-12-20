import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "."

ScrollView {
    id: root
    anchors.fill: parent
    clip: true
    contentWidth: availableWidth

    property var appTheme
    property var store

    ColumnLayout {
        width: Math.min(parent.width - 48, 800)
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        anchors.topMargin: 32
        anchors.bottomMargin: 32
        spacing: 24

        Text {
            text: "Налаштування"
            font.pixelSize: 32
            font.bold: true
            color: root.appTheme ? root.appTheme.textMain : "#000"
            Layout.fillWidth: true
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 180

            radius: 24
            color: root.appTheme ? root.appTheme.card : "#FFF"
            border.color: root.appTheme ? root.appTheme.border : "#E0E0E0"
            border.width: 1

            ColumnLayout {
                anchors.centerIn: parent
                spacing: 24
                width: parent.width - 48

                Text {
                    text: "Тема оформлення"
                    font.pixelSize: 20
                    font.bold: true
                    color: root.appTheme ? root.appTheme.textMain : "#000"
                    Layout.alignment: Qt.AlignHCenter
                }

                ThemeSelector {
                    Layout.alignment: Qt.AlignHCenter

                    appTheme: root.appTheme
                    currentIndex: root.store ? root.store.themeIndex : 0

                    onSelected: function(idx) {
                        if (root.store) root.store.themeIndex = idx
                    }
                }
            }
        }
        Item { Layout.fillHeight: true }
    }
}

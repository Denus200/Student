import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import ".."
import "../.."

ColumnLayout {
    id: root

    property var appTheme
    property var bestData: ({})
    property var worstData: ({})

    Layout.fillWidth: true
    Layout.fillHeight: true
    spacing: 24

    //CARD 1: Ви забиваєте про
    Card {
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.minimumHeight: 128
        padding: 20
        cornerRadius: 16
        appTheme: root.appTheme

        RowLayout {
            anchors.fill: parent
            anchors.margins: 0
            spacing: 16

            Rectangle {
                Layout.preferredWidth: 60
                Layout.preferredHeight: 60
                radius: 8
                color: "#E0E0E0"

                Text {
                    anchors.centerIn: parent
                    font.pixelSize: 28
                    text: root.worstData.icon !== undefined
                          ? root.worstData.icon
                          : "😴"
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 4

                Text {
                    Layout.fillWidth: true
                    text: "Ви забиваєте про"
                    font.pixelSize: 14
                    color: root.appTheme.textSecondary
                }

                Text {
                    Layout.fillWidth: true
                    text: root.worstData.name !== undefined
                          ? root.worstData.name
                          : "Немає проблемних звичок"
                    font.pixelSize: 22
                    font.bold: true
                    color: root.appTheme.textMain
                    wrapMode: Text.WordWrap
                    maximumLineCount: 2
                    elide: Text.ElideRight
                }

                Text {
                    Layout.fillWidth: true
                    font.pixelSize: 12
                    color: root.appTheme.textSecondary
                    wrapMode: Text.WordWrap
                    text: root.worstData.name !== undefined
                          ? "Ви вже " + root.worstData.overdueDays +
                            " днів не виконували цю звичку"
                          : "Продовжуйте в тому ж дусі!"
                }
            }
        }
    }

    //CARD 2: Найкраща звичка
    Card {
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.minimumHeight: 128
        padding: 20
        cornerRadius: 16
        appTheme: root.appTheme

        RowLayout {
            anchors.fill: parent
            anchors.margins: 0
            spacing: 16

            Rectangle {
                Layout.preferredWidth: 60
                Layout.preferredHeight: 60
                radius: 8
                color: "#E0E0E0"

                Text {
                    anchors.centerIn: parent
                    font.pixelSize: 28
                    text: root.bestData.icon !== undefined
                          ? root.bestData.icon
                          : "⭐"
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 4

                Text {
                    Layout.fillWidth: true
                    text: "Найкраща звичка"
                    font.pixelSize: 14
                    color: root.appTheme.textSecondary
                }

                Text {
                    Layout.fillWidth: true
                    text: root.bestData.name !== undefined
                          ? root.bestData.name
                          : "Поки що немає стабільної звички"
                    font.pixelSize: 22
                    font.bold: true
                    color: root.appTheme.textMain
                    wrapMode: Text.WordWrap
                    maximumLineCount: 2
                    elide: Text.ElideRight
                }

                Text {
                    Layout.fillWidth: true
                    font.pixelSize: 12
                    color: root.appTheme.textSecondary
                    wrapMode: Text.WordWrap
                    text: root.bestData.name !== undefined
                          ? "Ви дотримуєтесь вже " + root.bestData.streak + " днів"
                          : "Сформуйте одну звичку, щоб побачити прогрес"
                }
            }
        }
    }
}

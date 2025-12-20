import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import ".."
import "../.."
import "../../.."

Item {
    id: root
    anchors.fill: parent

    property var appTheme
    MouseArea { anchors.fill: parent }

    ColumnLayout {
        anchors.centerIn: parent
        width: Math.min(parent.width - 48, 400)
        spacing: 32

        ColumnLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: 16
            Rectangle {
                Layout.alignment: Qt.AlignHCenter
                width: 80
                height: 80
                radius: 20
                color: root.appTheme ? root.appTheme.primary : "#FF3B30"

                layer.enabled: true

                Text {
                    anchors.centerIn: parent
                    text: "H"
                    font.pixelSize: 48
                    font.bold: true
                    color: "white"
                }
            }

            ColumnLayout {
                spacing: 4
                Text {
                    text: "Habit Tracker"
                    font.pixelSize: 24
                    font.bold: true
                    color: root.appTheme ? root.appTheme.textMain : "#000"
                    Layout.alignment: Qt.AlignHCenter
                }
                Text {
                    text: "Версія 1.0.0"
                    font.pixelSize: 14
                    color: root.appTheme ? root.appTheme.textSecondary : "#888"
                    Layout.alignment: Qt.AlignHCenter
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: infoCol.implicitHeight + 48 // Висота по вмісту

            radius: 24
            color: root.appTheme ? root.appTheme.card : "#FFFFFF"
            border.color: root.appTheme ? root.appTheme.border : "#E0E0E0"
            border.width: 1

            ColumnLayout {
                id: infoCol
                anchors.centerIn: parent
                width: parent.width - 48
                spacing: 20

                Text {
                    text: "Курсовий проект"
                    font.pixelSize: 12
                    font.bold: true
                    color: root.appTheme ? root.appTheme.primary : "#FF3B30"
                    Layout.alignment: Qt.AlignHCenter
                    font.capitalization: Font.AllUppercase
                    opacity: 0.8
                }

                Rectangle {
                    Layout.fillWidth: true; height: 1;
                    color: root.appTheme ? root.appTheme.border : "#EEE"
                }

                ColumnLayout {
                    spacing: 8
                    Layout.alignment: Qt.AlignHCenter

                    Text {
                        text: "Виконав студент групи"
                        font.pixelSize: 14
                        color: root.appTheme ? root.appTheme.textSecondary : "#888"
                        Layout.alignment: Qt.AlignHCenter
                    }
                    Text {
                        text: "КІУКІ-23-3"
                        font.pixelSize: 18
                        font.bold: true
                        color: root.appTheme ? root.appTheme.textMain : "#000"
                        Layout.alignment: Qt.AlignHCenter
                    }
                }

                ColumnLayout {
                    spacing: 8
                    Layout.alignment: Qt.AlignHCenter

                    Text {
                        text: "Автор"
                        font.pixelSize: 14
                        color: root.appTheme ? root.appTheme.textSecondary : "#888"
                        Layout.alignment: Qt.AlignHCenter
                    }
                    Text {
                        text: "Коржик Денис"
                        font.pixelSize: 18
                        font.bold: true
                        color: root.appTheme ? root.appTheme.textMain : "#000"
                        Layout.alignment: Qt.AlignHCenter
                    }
                }
            }
        }

        Text {
            text: "© 2025 HabitTracker"
            font.pixelSize: 12
            color: root.appTheme ? root.appTheme.textPlaceholder : "#AAA"
            Layout.alignment: Qt.AlignHCenter
        }
    }
}

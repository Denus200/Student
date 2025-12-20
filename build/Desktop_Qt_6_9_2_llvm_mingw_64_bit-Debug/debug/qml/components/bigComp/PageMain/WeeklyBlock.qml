import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import ".."
import "../.."

Card {
    id: root

    property var model: []
    property var startDate
    property var endDate
    property bool isUltraWide: false
    property int labelWidth: isUltraWide ? 140 : 75
    property int squareSize: isUltraWide ? 28 : 20

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        RowLayout {
            Layout.fillWidth: true

            Text {
                Layout.alignment: Qt.AlignLeft | Qt.AlignTop
                text: "Завершено за тиждень"
                font.pixelSize: 20
                font.weight: Font.DemiBold
                color: root.appTheme ? root.appTheme.textMain : "#000"
            }

            Item {
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignTop
            }

            ToolButton {
                Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
                text: "?"
                ToolTip.visible: hovered
                ToolTip.delay: 300
                ToolTip.text: "🟩 виконано\n🟥 пропущено\n⚪ майбутній день\n⬛ день не обов'язковий"
            }
        }

        Text {
            Layout.topMargin: 4
            Layout.bottomMargin: 20
            font.pixelSize: 12
            color: root.appTheme ? root.appTheme.textSecondary : "#555"
            text: Qt.formatDate(startDate, "dd.MM.yyyy") + " — " +
                  Qt.formatDate(endDate,   "dd.MM.yyyy")
        }

        ScrollView {
            Layout.fillWidth: true
            Layout.fillHeight: true

            clip: true
            contentWidth: availableWidth

            ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
            ScrollBar.vertical.policy: ScrollBar.AsNeeded

            ColumnLayout {
                width: parent.parent.availableWidth
                spacing: 12

                Repeater {
                    model: root.model

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 16

                        Text {
                            text: modelData.icon + " " + modelData.name
                            font.pixelSize: 16
                            color: root.appTheme ? root.appTheme.textMain : "#000"
                            Layout.preferredWidth: root.labelWidth
                            Layout.minimumWidth:  root.labelWidth
                            Layout.maximumWidth:  root.labelWidth
                            elide: Text.ElideRight
                            verticalAlignment: Text.AlignVCenter
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 6

                            Repeater {
                                model: modelData.days

                                WeeklySquare {
                                    state: modelData.state
                                    size: root.squareSize
                                    appTheme: root.appTheme
                                }
                            }
                        }
                    }
                }

                Text {
                    visible: root.model.length === 0
                    text: "Немає звичок для відображення за цей тиждень"
                    font.pixelSize: 14
                    color: root.appTheme ? root.appTheme.textSecondary : "#555"
                }
            }
        }
    }
}

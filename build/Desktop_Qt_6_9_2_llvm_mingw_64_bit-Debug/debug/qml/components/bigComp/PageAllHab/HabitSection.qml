import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "."
import ".."
import "../.."

Item {
    id: root

    property string title: ""
    property var model: []
    property var appTheme
    property bool collapsed: false

    signal statusChangeRequested(string id, string newStatus, string actionLabel)
    signal editRequested(var habit)

    implicitWidth: parent ? parent.width : 800
    implicitHeight: sectionColumn.implicitHeight

    ColumnLayout {
        id: sectionColumn
        anchors.left: parent.left
        anchors.right: parent.right
        spacing: 8

        RowLayout {
            Layout.fillWidth: true
            spacing: 8

            ToolButton {
                id: toggleButton
                checkable: true
                checked: !root.collapsed
                onClicked: root.collapsed = !root.collapsed

                contentItem: Text {
                    text: root.collapsed ? "▶" : "▼"
                    font.pixelSize: 12
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    color: appTheme ? appTheme.textSecondary : "#555"
                }
            }

            Text {
                text: root.title
                font.pixelSize: 18
                font.weight: Font.DemiBold
                color: appTheme ? appTheme.textMain : "#333333"
            }

            Item { Layout.fillWidth: true }
        }

        Flow {
            id: cardsFlow
            Layout.fillWidth: true
            visible: !root.collapsed
            spacing: 16
            clip: false

            Repeater {
                model: root.model

                HabitListItem {
                    appTheme: root.appTheme
                    habit: modelData

                    width: (cardsFlow.width - 16*3) / 4
                    height: 56

                    onEditRequested: function(habit) {
                        root.editRequested(habit)
                    }

                    onStatusChangeRequested: function(id, newStatus, actionLabel) {
                        root.statusChangeRequested(id, newStatus, actionLabel)
                    }
                }
            }
        }
    }
}

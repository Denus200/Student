import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import ".."
import "../.."

Card {
    id: root

    property var store

    property var todayModel: []
    property int todayTotal: 0
    property int todayDone: 0

    property var reloadToday
    property var reloadWeekly
    property var reloadGraph
    property var reloadHighlights

    property string dateIso: Qt.formatDate(new Date(), "yyyy-MM-dd")

    cornerRadius: 16
    padding: 24

    ColumnLayout {
        anchors.fill: parent
        spacing: 16

        ColumnLayout {
            spacing: 4
            Text {
                text: "Вітаю вас"
                font.pixelSize: 20
                font.weight: Font.DemiBold
                color: root.appTheme ? root.appTheme.textMain : "#000"
            }
            Text {
                text: "Ваші сьогоднішні цілі"
                font.pixelSize: 16
                color: root.appTheme ? root.appTheme.textSecondary : "#555"
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.topMargin: 32
            Layout.preferredHeight: 12
            radius: 6
            color: root.appTheme.border // было #E5E5E5

            Rectangle {
                id: progressFill
                anchors.left: parent.left
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                radius: 6
                width: parent.width * (root.todayTotal > 0 ? root.todayDone / root.todayTotal : 0)

                Behavior on width { NumberAnimation { duration: 500; easing.type: Easing.OutCubic } }

                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#F44336" }
                    GradientStop { position: 0.5; color: "#FFEB3B" }
                    GradientStop { position: 1.0; color: "#4CAF50" }
                }
            }
        }

        TodayHabitsList {
            Layout.fillWidth: true
            Layout.fillHeight: true

            appTheme: root.appTheme

            habits: root.todayModel
            dateIso: root.dateIso

            onItemToggled: function(id, done) {
                root.store.setDone(id, root.dateIso, done)
                root.reloadToday()
                root.reloadWeekly()
                root.reloadGraph()
                root.reloadHighlights()
            }
        }
    }
}

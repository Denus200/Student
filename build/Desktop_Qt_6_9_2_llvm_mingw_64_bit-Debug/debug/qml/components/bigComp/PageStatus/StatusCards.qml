import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import ".."
import "../.."
import "../../../"
import "../PageAllHab"

ScrollView {
    id: root
    anchors.fill: parent
    clip: true

    property var appTheme
    property var habitsModel
    property int selectedYear: 2025
    property var habitStore

    onHabitStoreChanged: reloadData()

    property var rawHabits: []

    readonly property int stateDone: 2
    readonly property int stateMissed: 3

    ScrollBar.vertical.policy: ScrollBar.AsNeeded

    property int gridColumns: {
        if (root.width >= 1400) return 4
        if (root.width >= 1200) return 3
        if (root.width >= 800)  return 2
        return 1
    }

    function reloadData() {
        if (habitStore && habitStore.habits) {
            rawHabits = habitStore.habits
        } else {
            rawHabits = []
        }
    }

    Component.onCompleted: reloadData()

    Connections {
        target: habitStore
        ignoreUnknownSignals: true
        function onHabitsChanged() { reloadData() }
    }

    function getHabitsByStatus(status) {
        var list = []
        if (!rawHabits) return list

        for (var i = 0; i < rawHabits.length; i++) {
            var item = rawHabits[i]
            var itemStatus = item.status ? item.status : "active"
            if (itemStatus === status) list.push(item)
        }
        return list
    }

    Component {
        id: cardDelegate

        Rectangle {
            id: card

            property var habit: modelData
            property string habitId: habit.id
            property string habitName: habit.name
            property string habitIcon: habit.icon

            property int spacing: 16
            width: (parent.width - (spacing * (root.gridColumns - 1))) / root.gridColumns

            height: 120
            radius: 16

            color: appTheme ? appTheme.card : "#FFFFFF"
            border.color: appTheme ? appTheme.border : "#E0E0E0"
            border.width: 1

            property int planned: {
                if (!root.habitStore || !habitId) return 0
                var store = root.habitStore
                var today = new Date()
                var count = 0

                for (var m = 0; m < 12; m++) {
                    var days = new Date(selectedYear, m + 1, 0).getDate()
                    for (var d = 1; d <= days; d++) {
                        var date = new Date(selectedYear, m, d)
                        if (selectedYear === today.getFullYear() && date > today) continue
                        if (selectedYear > today.getFullYear()) break

                        var iso = Qt.formatDate(date, "yyyy-MM-dd")
                        var state = store.dayState(habitId, iso)
                        if (state === root.stateDone || state === root.stateMissed) count++
                    }
                }
                return count
            }

            property int doneCount: {
                if (!root.habitStore || !habitId) return 0
                var store = root.habitStore
                var today = new Date()
                var count = 0
                for (var m = 0; m < 12; m++) {
                    var days = new Date(selectedYear, m + 1, 0).getDate()
                    for (var d = 1; d <= days; d++) {
                        var date = new Date(selectedYear, m, d)
                        if (selectedYear === today.getFullYear() && date > today) continue
                        if (selectedYear > today.getFullYear()) break

                        var iso = Qt.formatDate(date, "yyyy-MM-dd")
                        var state = store.dayState(habitId, iso)
                        if (state === root.stateDone) count++
                    }
                }
                return count
            }

            property int progress: planned > 0 ? Math.round(doneCount / planned * 100) : 0

            property color progressColor: {
                if (progress <= 25) return appTheme ? appTheme.primary : "#FF3B30"
                if (progress <= 75) return "#FFCC00"
                return appTheme ? appTheme.primaryCheck : "#4CD964"
            }

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 16
                spacing: 10

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 8
                    Text {
                        text: habitIcon
                        font.pixelSize: 26
                        visible: habitIcon !== ""
                        color: appTheme ? appTheme.textMain : "#000"
                    }
                    Text {
                        text: habitName
                        color: appTheme ? appTheme.textMain : "#000"
                        font.pixelSize: 18
                        font.bold: true
                        Layout.fillWidth: true
                        elide: Text.ElideRight
                    }
                    MouseArea {
                        Layout.preferredWidth: 24
                        Layout.preferredHeight: 24
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: editDialog.openForHabit(habit)
                        Image {
                            anchors.centerIn: parent
                            source: "../../../icons/Edit Icon.svg"
                            width: 18; height: 18
                            fillMode: Image.PreserveAspectFit
                            opacity: 0.5
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true; height: 12; radius: 6
                    color: appTheme ? appTheme.modeInactiveBorder : "#F0F0F0"
                    border.width: 0

                    Rectangle {
                        width: parent.width * (progress / 100)
                        height: parent.height; radius: 6;
                        color: progressColor
                        Behavior on width { NumberAnimation { duration: 500 } }
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    Text {
                        text: "0%";
                        font.pixelSize: 12;
                        color: appTheme ? appTheme.textSecondary : "#888"
                    }
                    Item { Layout.fillWidth: true }
                    Text {
                        text: progress + "%";
                        font.pixelSize: 12;
                        font.bold: true;
                        color: appTheme ? appTheme.textSecondary : "#888"
                    }
                    Item { Layout.fillWidth: true }
                    Text {
                        text: "100%";
                        font.pixelSize: 12;
                        color: appTheme ? appTheme.textSecondary : "#888"
                    }
                }
            }
        }
    }

    ColumnLayout {
        width: root.width
        spacing: 32

        component SectionHeader: Text {
            font.pixelSize: 22
            font.bold: true
            color: appTheme ? appTheme.textMain : "#000"
            Layout.leftMargin: 4
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 16
            property var sectionData: getHabitsByStatus("active")
            visible: sectionData.length > 0

            SectionHeader { text: "Активні звички" }
            Flow {
                Layout.fillWidth: true
                spacing: 16
                Repeater { model: parent.parent.sectionData; delegate: cardDelegate }
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 16
            property var sectionData: getHabitsByStatus("paused")
            visible: sectionData.length > 0

            SectionHeader { text: "Призупинені звички" }
            Flow {
                Layout.fillWidth: true
                spacing: 16
                Repeater { model: parent.parent.sectionData; delegate: cardDelegate }
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 16
            property var sectionData: getHabitsByStatus("draft")
            visible: sectionData.length > 0

            SectionHeader { text: "Чернетка" }
            Flow {
                Layout.fillWidth: true
                spacing: 16
                Repeater { model: parent.parent.sectionData; delegate: cardDelegate }
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 16
            property var sectionData: getHabitsByStatus("archived")
            visible: sectionData.length > 0

            SectionHeader { text: "Архів" }
            Flow {
                Layout.fillWidth: true
                spacing: 16
                Repeater { model: parent.parent.sectionData; delegate: cardDelegate }
            }
        }

        Item { height: 50; Layout.fillWidth: true }
    }

    EditHabitDialog {
        id: editDialog
        onSaveRequested: function(id, newName, newStatus) {
            habitStore.renameHabit(id, newName)
            habitStore.setStatus(id, newStatus)
        }
        onDeleteRequested: function(id) {
            habitStore.removeHabit(id)
        }
    }
}

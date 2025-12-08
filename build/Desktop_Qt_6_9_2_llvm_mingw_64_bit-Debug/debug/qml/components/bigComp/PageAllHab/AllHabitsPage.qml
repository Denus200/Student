import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import ".."
import "../.."
import "../../../dialogs"

ScrollView {
    id: root

    property var appTheme
    property var allHabits: []

    property string pendingId: ""
    property string pendingStatus: ""

    property bool dontAskAgainActive: false
    property var editingHabit: null

    width: parent ? parent.width : 800
    height: parent ? parent.height : 600
    contentWidth: availableWidth
    contentHeight: contentColumn.implicitHeight
    clip: true

    function reload() {
        allHabits = habitStore.habits
    }

    function askConfirm(id, status, label) {
        if (dontAskAgainActive) {
            habitStore.setStatus(id, status)
            return
        }

        pendingId = id
        pendingStatus = status
        confirmDialog.titleText = "Підтвердження"
        confirmDialog.messageText = "Ви впевнені, що хочете " + label + "?"
        confirmDialog.open()
    }

    function habitsByStatus(status) {
        var arr = []
        for (var i = 0; i < allHabits.length; ++i) {
            var h = allHabits[i]
            if (h.status === status)
                arr.push(h)
        }
        arr.sort(function (a, b) {
            return a.name.localeCompare(b.name, "uk")
        })
        return arr
    }

    function openEditDialog(habit) {
        editingHabit = habit
        editHabitDialog.openForHabit(habit)
    }

    Component.onCompleted: reload()

    Connections {
        target: habitStore
        function onHabitsChanged() {
            root.reload()
        }
    }

    ColumnLayout {
        id: contentColumn
        width: parent.width
        spacing: 24

        HabitSection {
            appTheme: root.appTheme
            title: "Активні звички"
            model: root.habitsByStatus("active")

            onStatusChangeRequested: function(id, newStatus, actionLabel) {
                askConfirm(id, newStatus, actionLabel)
            }

            onEditRequested: function(habit) {
                root.openEditDialog(habit)
            }
        }

        HabitSection {
            appTheme: root.appTheme
            title: "Призупинені звички"
            model: root.habitsByStatus("paused")

            onStatusChangeRequested: function(id, newStatus, actionLabel) {
                askConfirm(id, newStatus, actionLabel)
            }

            onEditRequested: function(habit) {
                root.openEditDialog(habit)
            }
        }

        HabitSection {
            appTheme: root.appTheme
            title: "Чернетка"
            model: root.habitsByStatus("draft")

            onStatusChangeRequested: function(id, newStatus, actionLabel) {
                askConfirm(id, newStatus, actionLabel)
            }

            onEditRequested: function(habit) {
                root.openEditDialog(habit)
            }
        }


        HabitSection {
            appTheme: root.appTheme
            title: "Архів"
            model: root.habitsByStatus("archived")

            onStatusChangeRequested: function(id, newStatus, actionLabel) {
                askConfirm(id, newStatus, actionLabel)
            }

            onEditRequested: function(habit) {
                root.openEditDialog(habit)
            }
        }


        Item { Layout.fillHeight: true }
    }

    ConfirmDialog {
        id: confirmDialog
        onAccepted: {
            dontAskAgainActive = dontAskChecked
            habitStore.setStatus(pendingId, pendingStatus)
        }
    }

    EditHabitDialog {
        id: editHabitDialog

        onSaveRequested: function(id, newName, newStatus) {
            habitStore.renameHabit(id, newName)
            habitStore.setStatus(id, newStatus)
        }

        onDeleteRequested: function(id) {
            habitStore.removeHabit(id)
        }
    }

}

import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import ".."
import "../.."
import "../../../dialogs"
import "../../../components"
import "../../../styles"

Popup {
    id: root
    modal: true
    focus: true
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside

    Theme { id: theme }

    property string habitId: ""
    property string originalFrequency: ""
    property var originalDates: []
    property bool hasHistory: false

    property string selectedEmoji: ""
    property var emojiList: ["🏃","🏋️","🚴","🧘‍♂️","📚","🎨","💻","🎧","🎸","💰","🥗","🚰"]
    property var selectedDates: []

    signal saveRequested(string id, string name, string icon, string status,
                         string freq, int interval, int dom, var dates, bool repWeekly, var wDays, bool clearHist)
    signal deleteRequested(string id)

    width: Math.min(parent ? parent.width * 0.9 : 600, 600)
    height: Math.min(contentColumn.implicitHeight + 80, parent ? parent.height * 0.9 : 800)

    x: parent ? (parent.width - width) / 2 : 0
    y: parent ? (parent.height - height) / 2 : 0

    background: Rectangle {
        radius: 16
        color: theme.card
        border.color: theme.border
        border.width: 1
    }

    Flickable {
        anchors.fill: parent
        anchors.margins: 24
        contentWidth: width - 48
        contentHeight: contentColumn.implicitHeight
        clip: true
        ScrollBar.vertical: ScrollBar {}

        ColumnLayout {
            id: contentColumn
            width: parent.width
            spacing: 16

            Text {
                text: "Редагування звички"
                font.pixelSize: 20
                font.weight: Font.DemiBold
                color: theme.textMain
                Layout.fillWidth: true
            }

            ColumnLayout {
                Layout.fillWidth: true; spacing: 4
                Text { text: "Назва звички"; font.pixelSize: 14; color: theme.textSecondary }
                FormTextField { id: nameField; Layout.fillWidth: true; appTheme: theme }
            }

            ColumnLayout {
                Layout.fillWidth: true; spacing: 4
                Text { text: "Іконка: " + root.selectedEmoji; font.pixelSize: 14; color: theme.textSecondary }
                Flow {
                    Layout.fillWidth: true; spacing: 6; Layout.preferredHeight: childrenRect.height
                    Repeater {
                        model: root.emojiList
                        Rectangle {
                            width: 44; height: 44; radius: 10
                            border.width: 2
                            border.color: root.selectedEmoji === modelData ? theme.primary : theme.border
                            color: root.selectedEmoji === modelData ? theme.primary : (hoverArea.containsMouse ? theme.itemHoverBackground : theme.card)
                            Text { anchors.centerIn: parent; text: modelData; font.pixelSize: 22; color: root.selectedEmoji === modelData ? theme.primaryText : theme.textMain }
                            MouseArea { id: hoverArea; anchors.fill: parent; onClicked: root.selectedEmoji = modelData; hoverEnabled: true; cursorShape: Qt.PointingHandCursor }
                        }
                    }
                }
            }

            ColumnLayout {
                Layout.fillWidth: true; spacing: 4
                Text { text: "Частота"; font.pixelSize: 14; color: theme.textSecondary }
                FormComboBox {
                    id: freqCombo
                    Layout.fillWidth: true; appTheme: theme
                    model: ["Щоденно", "Щотижнево (кожні 7 днів)", "Щомісячно", "Вибрати дати"]
                }
            }

            RowLayout {
                visible: freqCombo.currentIndex === 2; spacing: 8
                Text { text: "День місяця:"; font.pixelSize: 14; color: theme.textMain }
                SpinBox { id: monthlyDaySpin; from: 1; to: 31; value: 1 }
            }

            ColumnLayout {
                visible: freqCombo.currentIndex === 3; Layout.fillWidth: true; spacing: 8

                DatePicker {
                    id: customDatePicker
                    Layout.fillWidth: true; height: 280; appTheme: theme
                    onDatesChanged: function(list) { root.selectedDates = list }
                }

                Text { text: "Обрані дати: " + root.selectedDates.length; font.pixelSize: 12; color: theme.textSecondary }
                CheckBox {
                    id: repeatWeeklyCheck; text: "Повторювати щотижня"
                    contentItem: Text { text: repeatWeeklyCheck.text; color: theme.textMain; font: repeatWeeklyCheck.font; verticalAlignment: Text.AlignVCenter; leftPadding: repeatWeeklyCheck.indicator.width + 10 }
                }
            }

            ColumnLayout {
                Layout.fillWidth: true; spacing: 4
                Text { text: "Статус"; font.pixelSize: 14; color: theme.textSecondary }
                FormComboBox { id: statusCombo; Layout.fillWidth: true; appTheme: theme; model: ["Активна", "Призупинена", "Чернетка", "Архів"] }
            }

            RowLayout {
                Layout.fillWidth: true; Layout.topMargin: 12; spacing: 12
                Button {
                    text: "Видалити"; Layout.preferredWidth: 100
                    background: Rectangle { radius: 22; color: theme.modeActiveBackground; border.color: theme.danger; border.width: 1 }
                    contentItem: Text { text: parent.text; color: theme.danger; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                    onClicked: { root.deleteRequested(root.habitId); root.close() }
                }
                Item { Layout.fillWidth: true }
                PrimaryButton { text: "Зберегти"; onClicked: trySave() }
                Button {
                    text: "Скасувати"; Layout.preferredWidth: 100
                    background: Rectangle { radius: 22; color: theme.background; border.color: theme.border; border.width: 1 }
                    contentItem: Text { text: parent.text; color: theme.textMain; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                    onClicked: root.close()
                }
            }
        }
    }

    function openForHabit(habit) {
        if (!habit) return
        habitId = habit.id
        nameField.text = habit.name
        selectedEmoji = habit.icon || "🏃"

        var s = habit.status
        if (s === "active") statusCombo.currentIndex = 0
        else if (s === "paused") statusCombo.currentIndex = 1
        else if (s === "draft") statusCombo.currentIndex = 2
        else statusCombo.currentIndex = 3

        var count = 0
        if (habit.history) {
            for (var k in habit.history) count++
        }
        hasHistory = (count > 0)

        originalFrequency = habit.frequency

        if (habit.frequency === "daily") {
            freqCombo.currentIndex = 0
        } else if (habit.frequency === "weekly") {
            freqCombo.currentIndex = 1
        } else if (habit.frequency === "monthly") {
            freqCombo.currentIndex = 2
            monthlyDaySpin.value = habit.dayOfMonth || 1
        } else {
            freqCombo.currentIndex = 3
            var dates = []
            if (habit.dates && typeof habit.dates === 'object') {
                for(var i=0; i<habit.dates.length; i++) {
                    dates.push(habit.dates[i])
                }
            }
            originalDates = dates.slice()
            root.selectedDates = dates

            customDatePicker.setDates(dates)

            if (dates.length > 0) {
                var parts = dates[0].split("-")
                if (parts.length === 3) {
                    customDatePicker.year = parseInt(parts[0])
                    customDatePicker.month = parseInt(parts[1]) - 1
                }
            }
            customDatePicker.rebuildMonth()
            repeatWeeklyCheck.checked = habit.repeatWeekly
        }
        root.open()
    }

    function trySave() {
        var newFreqKey = "daily"
        if (freqCombo.currentIndex === 1) newFreqKey = "weekly"
        else if (freqCombo.currentIndex === 2) newFreqKey = "monthly"
        else if (freqCombo.currentIndex === 3) newFreqKey = "custom"

        var freqChanged = false
        if (newFreqKey !== originalFrequency) {
            freqChanged = true
        } else if (newFreqKey === "custom") {
            if (root.selectedDates.length !== root.originalDates.length) {
                freqChanged = true
            } else {
                for (var i = 0; i < root.selectedDates.length; i++) {
                    var found = false
                    for (var j = 0; j < root.originalDates.length; j++) {
                        if (root.originalDates[j] === root.selectedDates[i]) {
                            found = true; break;
                        }
                    }
                    if (!found) { freqChanged = true; break; }
                }
            }
        }

        if (root.hasHistory && freqChanged) {
            warningDialog.open()
        } else {
            finalizeSave(false)
        }
    }

    function finalizeSave(clearHistory) {
        var name = nameField.text.trim()
        if (name.length === 0) return

        var statusKey = "active"
        if (statusCombo.currentIndex === 1) statusKey = "paused"
        if (statusCombo.currentIndex === 2) statusKey = "draft"
        if (statusCombo.currentIndex === 3) statusKey = "archived"

        var freqKey = "daily"
        var intervalDays = 0; var dom = 0; var datesList = []; var repWeekly = false; var wList = []

        if (freqCombo.currentIndex === 0) { freqKey = "daily"; intervalDays = 1; }
        else if (freqCombo.currentIndex === 1) { freqKey = "weekly"; intervalDays = 7; }
        else if (freqCombo.currentIndex === 2) { freqKey = "monthly"; dom = monthlyDaySpin.value; }
        else {
            freqKey = "custom"
            datesList = root.selectedDates
            repWeekly = repeatWeeklyCheck.checked
            if (repWeekly) {
                var used = {};
                for (var i = 0; i < datesList.length; ++i) {
                    var parts = datesList[i].split("-")
                    var d = new Date(parseInt(parts[0]), parseInt(parts[1]) - 1, parseInt(parts[2]))
                    var jsDay = d.getDay(); var w = jsDay === 0 ? 7 : jsDay
                    if (!used[w]) { used[w] = true; wList.push(w) }
                }
            }
        }

        root.saveRequested(habitId, name, selectedEmoji, statusKey,
                           freqKey, intervalDays, dom, datesList, repWeekly, wList, clearHistory)
        root.close()
    }

    ConfirmDialog {
        id: warningDialog
        titleText: "Увага"
        messageText: "Якщо ви зміните частоту звички, минула історія буде видалена."

        showDontAsk: false

        onAccepted: finalizeSave(true)
        onCancelled: {
            console.log("EditDialog: Збереження скасовано користувачем")
        }
    }
}

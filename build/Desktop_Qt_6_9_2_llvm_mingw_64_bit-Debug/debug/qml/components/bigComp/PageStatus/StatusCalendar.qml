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
    onSelectedYearChanged: reloadData()

    property var rawHabits: []

    // Константы состояний
    readonly property int stateNotRequired: 0
    readonly property int stateNotArrived: 0
    readonly property int stateDone: 2
    readonly property int stateMissed: 3

    ScrollBar.vertical.policy: ScrollBar.AsNeeded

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

    function generateYearData(habitId) {
        var daysArr = []
        var store = root.habitStore
        if (!store) return daysArr

        var year = root.selectedYear
        var date = new Date(year, 0, 1)

        var startDay = date.getDay()
        var visualStartDay = (startDay === 0) ? 6 : startDay - 1

        for(var p=0; p<visualStartDay; p++) {
            daysArr.push({
                type: "placeholder",
                isFuture: false,
                state: -1,
                date: new Date(year, 0, 1)
            })
        }

        while (date.getFullYear() === year) {
            var iso = Qt.formatDate(date, "yyyy-MM-dd")
            var st = store.dayState(habitId, iso)

            var today = new Date()
            var isFuture = (year > today.getFullYear()) ||
                           (year === today.getFullYear() && date > today)

            daysArr.push({
                type: "day",
                date: new Date(date),
                iso: iso,
                state: st,
                isFuture: isFuture
            })
            date.setDate(date.getDate() + 1)
        }
        return daysArr
    }

    ColumnLayout {
        width: root.width
        spacing: 24

        Text {
            text: "Теплова карта активності"
            font.pixelSize: 22
            font.bold: true
            color: appTheme ? appTheme.textMain : "#000"
            visible: activeRepeater.count > 0
            Layout.leftMargin: 4
            Layout.topMargin: 10
        }

        Repeater {
            id: activeRepeater
            model: {
                var list = []
                if (!rawHabits) return list
                for(var i=0; i<rawHabits.length; i++) {
                    if (rawHabits[i].status === "active") list.push(rawHabits[i])
                }
                return list
            }

            delegate: Rectangle {
                id: card

                property var habit: modelData
                property string habitId: habit.id
                property string habitName: habit.name
                property string habitIcon: habit.icon // Достаем иконку

                Layout.fillWidth: true
                Layout.maximumWidth: 1600

                // ВАЖНО: Высота теперь зависит от содержимого + отступы (24 сверху + 24 снизу)
                Layout.preferredHeight: innerColumn.implicitHeight + 48

                radius: 16
                color: "#F3F3F3"
                border.color: "#E0E0E0"
                border.width: 1

                // --- АДАПТИВНАЯ МАТЕМАТИКА ---
                property real availableWidth: card.width - 48
                // Ограничиваем максимальный размер шага 26px, чтобы на 4к мониторах не было гигантов
                property real stepSize: Math.min(26, availableWidth / 54)
                property real boxSize: stepSize - 3

                ColumnLayout {
                    id: innerColumn
                    anchors.top: parent.top
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.margins: 24
                    spacing: 16

                    // 1. ЗАГОЛОВОК (ИКОНКА + ИМЯ + КНОПКА)
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 10

                        // --- ИКОНКА ---
                        Text {
                            text: habitIcon
                            font.pixelSize: 24
                            visible: habitIcon !== ""
                        }

                        // --- ИМЯ ---
                        Text {
                            text: habitName
                            font.pixelSize: 20
                            font.bold: true
                            color: appTheme ? appTheme.textMain : "#000"
                            Layout.fillWidth: true
                            elide: Text.ElideRight
                        }

                        // --- КНОПКА ---
                        MouseArea {
                            Layout.preferredWidth: 24
                            Layout.preferredHeight: 24
                            cursorShape: Qt.PointingHandCursor
                            onClicked: editDialog.openForHabit(habit)
                            Image {
                                anchors.centerIn: parent
                                source: "../../../icons/Edit Icon.svg"
                                width: 20; height: 20
                                fillMode: Image.PreserveAspectFit
                            }
                        }
                    }

                    // 2. КАЛЕНДАРЬ
                    Item {
                        id: calendarContainer
                        Layout.fillWidth: true

                        // Высота контейнера вычисляется динамически:
                        // Высота месяцев (ок. 20px) + (7 строк * шаг сетки) + запас
                        implicitHeight: 25 + (7 * card.stepSize)

                        // -- Дни недели слева --
                        Column {
                            x: 0
                            y: 20 // Отступ под месяцы
                            Repeater {
                                model: ["Пн", "Вт", "Ср", "Чт", "Пт", "Сб", "Нд"]
                                Item {
                                    width: 20
                                    height: card.stepSize
                                    Text {
                                        anchors.centerIn: parent
                                        text: modelData
                                        font.pixelSize: Math.max(9, card.boxSize * 0.5)
                                        color: "#888"
                                    }
                                }
                            }
                        }

                        // -- Месяцы сверху --
                        Repeater {
                            model: 12
                            Item {
                                property int monthIndex: index
                                property date firstDay: new Date(selectedYear, monthIndex, 1)
                                function getWeekOffset() {
                                    var start = new Date(selectedYear, 0, 1)
                                    var diff = firstDay - start
                                    var oneDay = 1000 * 60 * 60 * 24
                                    var dayOfYear = Math.floor(diff / oneDay)
                                    var startDayOffset = (start.getDay() === 0 ? 6 : start.getDay() - 1)
                                    return Math.floor((dayOfYear + startDayOffset) / 7)
                                }

                                x: 25 + (getWeekOffset() * card.stepSize)
                                y: 0
                                Text {
                                    text: Qt.formatDate(firstDay, "MMM")
                                    font.pixelSize: 11
                                    color: "#666"
                                }
                            }
                        }

                        // -- Сетка --
                        Grid {
                            x: 25
                            y: 20
                            rows: 7
                            flow: Grid.TopToBottom
                            spacing: 3

                            Repeater {
                                model: root.generateYearData(habitId)

                                Rectangle {
                                    width: card.boxSize
                                    height: card.boxSize
                                    radius: Math.max(2, card.boxSize / 5)

                                    property var itemData: modelData
                                    property bool isPlaceholder: itemData.type === "placeholder"
                                    property int st: itemData.state
                                    property bool isFut: itemData.isFuture

                                    visible: !isPlaceholder

                                    color: {
                                        if (isPlaceholder) return "transparent"
                                        if (st === root.stateDone) return "#4CD964"
                                        if (st === root.stateMissed) return "#FF3B30"
                                        if (isFut) return "#E0E0E0"
                                        return "transparent"
                                    }

                                    border.color: {
                                        if (st === root.stateDone || st === root.stateMissed || isFut)
                                            return "transparent"
                                        return "#D0D0D0"
                                    }
                                    border.width: 1

                                    MouseArea {
                                        anchors.fill: parent
                                        hoverEnabled: true
                                        onEntered: {
                                            if(!parent.isPlaceholder)
                                                tooltip.show(Qt.formatDate(parent.itemData.date, "dd.MM.yyyy"), parent)
                                        }
                                        onExited: tooltip.hide()
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }

        Item { height: 50; Layout.fillWidth: true }
    }

    ToolTip {
        id: tooltip
        delay: 0
        timeout: 2000
        contentItem: Text {
            text: tooltip.text
            color: "#fff"
            font.pixelSize: 12
        }
        background: Rectangle {
            color: "#333"
            radius: 4
        }
        function show(str, targetItem) {
            parent = targetItem
            text = str
            visible = true
        }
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

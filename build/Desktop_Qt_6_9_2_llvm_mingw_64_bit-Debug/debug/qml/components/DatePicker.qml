import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    id: root

    // Добавляем тему
    property var appTheme: null

    property var selectedDates: []
    signal datesChanged(var dates)

    property int year: (new Date()).getFullYear()
    property int month: (new Date()).getMonth()

    property int firstWeekday: 1
    property int daysInMonth: 31

    readonly property var monthNames: [
        "January","February","March","April","May","June",
        "July","August","September","October","November","December"
    ]

    readonly property var weekDays: ["Пн", "Вт", "Ср", "Чт", "Пт", "Сб", "Нд"]

    implicitWidth: 420
    implicitHeight: 260

    function rebuildMonth() {
        var first = new Date(year, month, 1)
        var jsDay = first.getDay()
        firstWeekday = (jsDay === 0 ? 7 : jsDay)

        var last = new Date(year, month + 1, 0)
        daysInMonth = last.getDate()
    }

    function goPrevMonth() {
        month--
        if (month < 0) {
            month = 11
            year--
        }
        rebuildMonth()
    }

    function goNextMonth() {
        month++
        if (month > 11) {
            month = 0
            year++
        }
        rebuildMonth()
    }

    function isSelected(day) {
        if (day < 1 || day > daysInMonth) return false
        var d = new Date(year, month, day)
        var iso = Qt.formatDate(d, "yyyy-MM-dd")
        return selectedDates.indexOf(iso) !== -1
    }

    function toggleDate(day) {
        if (day < 1 || day > daysInMonth) return
        var d = new Date(year, month, day)
        var iso = Qt.formatDate(d, "yyyy-MM-dd")

        var idx = selectedDates.indexOf(iso)
        if (idx === -1) selectedDates.push(iso)
        else selectedDates.splice(idx, 1)

        selectedDates = selectedDates.slice(0)
        datesChanged(selectedDates)
    }

    onYearChanged: rebuildMonth()
    onMonthChanged: rebuildMonth()
    Component.onCompleted: rebuildMonth()

    ColumnLayout {
        anchors.fill: parent
        spacing: 8

        RowLayout {
            Layout.fillWidth: true
            spacing: 8

            Button {
                text: "<"
                onClicked: root.goPrevMonth()
                implicitWidth: 40; implicitHeight: 28
                // Стили кнопки можно тоже привязать, но пока стандартные
            }

            Text {
                Layout.fillWidth: true
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                font.pixelSize: 14
                color: appTheme ? appTheme.textMain : "#000"
                text: root.monthNames[root.month] + " " + root.year
            }

            Button {
                text: ">"
                onClicked: root.goNextMonth()
                implicitWidth: 40; implicitHeight: 28
            }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 4
            Repeater {
                model: root.weekDays.length
                Text {
                    Layout.fillWidth: true
                    horizontalAlignment: Text.AlignHCenter
                    font.pixelSize: 12
                    font.bold: true
                    color: appTheme ? appTheme.textSecondary : "#555"
                    text: root.weekDays[index]
                }
            }
        }

        GridLayout {
            id: daysGrid
            Layout.fillWidth: true
            Layout.fillHeight: true
            columns: 7
            columnSpacing: 4
            rowSpacing: 4

            Repeater {
                model: 42

                Rectangle {
                    property int dayNumber: index - (root.firstWeekday - 1) + 1
                    property bool inMonth: dayNumber >= 1 && dayNumber <= root.daysInMonth
                    property bool selected: inMonth && root.isSelected(dayNumber)
                    property bool hovered: false

                    Layout.fillWidth: true
                    Layout.preferredHeight: 30
                    radius: 6

                    // РАМКА: Акцентный цвет
                    border.color: selected ?
                                  (appTheme ? appTheme.primary : "#FF3B30") :
                                  "#DDDDDD"

                    color: !inMonth ? "transparent"
                           : selected ? (appTheme ? appTheme.primary : "#FF3B30")
                           : hovered ? (appTheme ? appTheme.modeActiveBackground : "#FFE5E0")
                           : (appTheme ? appTheme.card : "#FFFFFF")

                    Text {
                        anchors.centerIn: parent
                        text: parent.inMonth ? parent.dayNumber : ""
                        font.pixelSize: 12
                        // ТЕКСТ: Белый на выбранном, иначе основной
                        color: parent.selected ?
                               (appTheme ? appTheme.primaryText : "#FFFFFF") :
                               (appTheme ? appTheme.textMain : "#333333")
                    }

                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: parent.inMonth ? Qt.PointingHandCursor : Qt.ArrowCursor
                        onEntered: parent.hovered = true
                        onExited: parent.hovered = false
                        onClicked: {
                            if (parent.inMonth) root.toggleDate(parent.dayNumber)
                        }
                    }
                }
            }
        }
    }
}

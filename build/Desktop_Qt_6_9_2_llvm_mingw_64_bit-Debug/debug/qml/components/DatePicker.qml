import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    id: root

    property var appTheme: null
    property var selectedDates: []

    signal datesChanged(var dates)

    property int year: new Date().getFullYear()
    property int month: new Date().getMonth()

    property int firstWeekday: 1
    property int daysInMonth: 31

    property int refreshCounter: 0

    readonly property var monthNames: [
        "Січень", "Лютий", "Березень", "Квітень", "Травень", "Червень",
        "Липень", "Серпень", "Вересень", "Жовтень", "Листопад", "Грудень"
    ]
    readonly property var weekDays: ["Пн", "Вт", "Ср", "Чт", "Пт", "Сб", "Нд"]

    implicitWidth: 420
    implicitHeight: 280

    function setDates(newList) {
        var arr = []
        if (newList && Array.isArray(newList)) {
            for (var i = 0; i < newList.length; i++) {
                arr.push(newList[i])
            }
        }
        selectedDates = arr
        refreshCounter++
    }

    function rebuildMonth() {
        var first = new Date(year, month, 1)
        var jsDay = first.getDay()
        firstWeekday = (jsDay === 0 ? 7 : jsDay)
        var last = new Date(year, month + 1, 0)
        daysInMonth = last.getDate()
    }

    function goPrevMonth() {
        month--
        if (month < 0) { month = 11; year-- }
        rebuildMonth()
    }

    function goNextMonth() {
        month++
        if (month > 11) { month = 0; year++ }
        rebuildMonth()
    }

    function isSelected(day) {
        if (day < 1 || day > daysInMonth) return false
        var m = month + 1
        var mStr = m < 10 ? "0" + m : "" + m
        var dStr = day < 10 ? "0" + day : "" + day
        var iso = year + "-" + mStr + "-" + dStr

        return selectedDates.indexOf(iso) !== -1
    }

    function toggleDate(day) {
        if (day < 1 || day > daysInMonth) return

        var m = month + 1
        var mStr = m < 10 ? "0" + m : "" + m
        var dStr = day < 10 ? "0" + day : "" + day
        var iso = year + "-" + mStr + "-" + dStr

        var idx = selectedDates.indexOf(iso)
        var newArr = []

        for(var i=0; i<selectedDates.length; i++) {
            newArr.push(selectedDates[i])
        }

        if (idx === -1) {
            newArr.push(iso)
        } else {
            newArr.splice(idx, 1)
        }

        selectedDates = newArr
        refreshCounter++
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
                implicitWidth: 40; implicitHeight: 32
                background: Rectangle {
                    color: parent.down ? "#ddd" : "transparent"
                    radius: 4
                    border.width: 1
                    border.color: appTheme ? appTheme.border : "#ccc"
                }
                contentItem: Text { text: parent.text; color: appTheme ? appTheme.textMain : "black"; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
            }

            Text {
                Layout.fillWidth: true
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                font.pixelSize: 16
                font.bold: true
                color: appTheme ? appTheme.textMain : "#000"
                text: root.monthNames[root.month] + " " + root.year
            }

            Button {
                text: ">"
                onClicked: root.goNextMonth()
                implicitWidth: 40; implicitHeight: 32
                background: Rectangle {
                    color: parent.down ? "#ddd" : "transparent"
                    radius: 4
                    border.width: 1
                    border.color: appTheme ? appTheme.border : "#ccc"
                }
                contentItem: Text { text: parent.text; color: appTheme ? appTheme.textMain : "black"; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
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

                    property int updateTrigger: root.refreshCounter

                    property bool isSelected: inMonth && root.isSelected(dayNumber)
                    property bool hovered: false

                    Layout.fillWidth: true
                    Layout.preferredHeight: 30
                    radius: 6

                    color: !inMonth ? "transparent" :
                           isSelected ? (appTheme ? appTheme.primary : "blue") :
                           hovered ? (appTheme ? appTheme.itemHoverBackground : "#eee") :
                           (appTheme ? appTheme.card : "white")

                    border.color: isSelected ? (appTheme ? appTheme.primary : "blue") : "transparent"
                    border.width: 1

                    Text {
                        anchors.centerIn: parent
                        text: parent.inMonth ? parent.dayNumber : ""
                        font.pixelSize: 12
                        color: parent.isSelected ? (appTheme ? appTheme.primaryText : "white") : (appTheme ? appTheme.textMain : "black")
                    }

                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: parent.inMonth ? Qt.PointingHandCursor : Qt.ArrowCursor

                        onEntered: parent.hovered = true
                        onExited: parent.hovered = false

                        onClicked: {
                            if (parent.inMonth) {
                                root.toggleDate(parent.dayNumber)
                            }
                        }
                    }
                }
            }
        }
    }
}

import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "components"
import "components/bigComp/PageMain"
import "components/bigComp/PageAllHab"
import "components/bigComp/PageStatus"
import "styles"
import "dialogs"

ApplicationWindow {
    id: rootWindow

    Theme { id: theme }

    visible: true
    width: 1365
    height: 768
    title: "Habit Tracker"

    property int currentPage: 0
    property bool isUltraWide: width >= 1600
    property int currentYear: new Date().getFullYear()

    ListModel {
        id: habitModel
    }

    Component.onCompleted: {
        habitModel.clear()
        var arr = habitStore.habits
        for (var i = 0; i < arr.length; i++) {
            habitModel.append(arr[i])
        }
    }

    background: Rectangle {
        color: theme.background
    }

    AddHabitDialog {
        id: addHabitDialog
    }

    RowLayout {
        anchors.fill: parent
        spacing: 0

        Rectangle {
            id: sidebar
            Layout.preferredWidth: 230
            Layout.fillHeight: true
            color: theme.sidebar

            ColumnLayout {
                anchors.fill: parent
                anchors.topMargin: 32
                anchors.bottomMargin: 32
                spacing: 24

                Rectangle {
                    Layout.alignment: Qt.AlignHCenter
                    width: 80
                    height: 80
                    radius: width / 2
                    color: theme.primary
                }

                PrimaryButton {
                    Layout.alignment: Qt.AlignHCenter
                    Layout.preferredWidth: 198
                    iconSource: "../icons/Add Icon.svg"
                    text: "Додати звичку"
                    onClicked: addHabitDialog.open()
                }

                Column {
                    Layout.fillWidth: true
                    Layout.topMargin: 16
                    spacing: 4

                    SideNavButton {
                        text: "Мої дані"
                        iconSource: "../icons/Home Icon.svg"
                        active: currentPage === 0
                        onClicked: currentPage = 0
                    }

                    SideNavButton {
                        text: "Всі звички"
                        iconSource: "../icons/Calendar Icon.svg"
                        active: currentPage === 1
                        onClicked: currentPage = 1
                    }

                    SideNavButton {
                        text: "Статистика"
                        iconSource: "../icons/Stats Icon.svg"
                        active: currentPage === 2
                        onClicked: currentPage = 2
                    }

                    SideNavButton {
                        text: "Налаштування"
                        iconSource: "../icons/Settings Icon.svg"
                        active: currentPage === 3
                        onClicked: currentPage = 3
                    }

                    SideNavButton {
                        text: "Про додаток"
                        iconSource: "../icons/Alert Icon.svg"
                        active: currentPage === 4
                        onClicked: currentPage = 4
                    }
                }

                Item {
                    Layout.fillHeight: true
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            color: "#FFFFFF"

            Loader {
                anchors.fill: parent
                anchors.margins: 32
                sourceComponent: currentPage === 0 ? myDataPage :
                                 currentPage === 1 ? allHabitsPage :
                                 currentPage === 2 ? statsPage :
                                 currentPage === 3 ? settingsPage :
                                                     aboutPage
            }
        }
    }

    // Page 0: Мої дані
    Component {
        id: myDataPage

        ScrollView {
            id: myDataRoot
            width: parent.width
            height: parent.height
            contentWidth: availableWidth
            clip: true

            property int topRowHeight: 380

            property var todayModel: []
            property int todayTotal: 0
            property int todayDone: 0

            function reloadToday() {
                todayModel = habitStore.todayHabits()
                todayTotal = todayModel.length

                var c = 0
                for (var i = 0; i < todayModel.length; ++i)
                    if (todayModel[i].done)
                        c++

                todayDone = c
            }

            property var startOfWeek: {
                var t = new Date()
                var dow = t.getDay()
                if (dow === 0) dow = 7
                t.setHours(0, 0, 0, 0)
                t.setDate(t.getDate() - (dow - 1))
                return t
            }
            property string startOfWeekIso: Qt.formatDate(startOfWeek, "yyyy-MM-dd")

            property var weeklyModel: []

            property var weeklyGraphModel: []

            property var bestHabitData: ({})
            property var worstHabitData: ({})

            readonly property int dayNotArrived: 0
            readonly property int dayNotRequired: 1
            readonly property int dayDone: 2
            readonly property int dayMissed: 3

            function reloadWeekly() {
                weeklyModel = habitStore.weeklyOverview(startOfWeekIso)
            }

            function reloadGraph() {
                weeklyGraphModel = habitStore.weeklyGraph(startOfWeekIso)
            }

            function reloadHighlights() {
                bestHabitData = habitStore.bestHabit()
                worstHabitData = habitStore.worstHabit()
            }

            Component.onCompleted: {
                reloadToday()
                reloadWeekly()
                reloadGraph()
                reloadHighlights()
            }

            Connections {
                target: habitStore
                function onHabitsChanged() {
                    myDataRoot.reloadToday()
                    myDataRoot.reloadWeekly()
                    myDataRoot.reloadGraph()
                    myDataRoot.reloadHighlights()
                }
            }

            ScrollBar.vertical.policy: ScrollBar.AsNeeded

            GridLayout{
                id: dashboardGrid
                width: parent.width
                height: Math.max(implicitHeight, myDataRoot.height)
                columns: 3
                columnSpacing: 24
                rowSpacing: 24

                //CARD 1: Вітаю вас
                TodayOverviewBlock {
                    Layout.row: 0
                    Layout.column: 0

                    Layout.fillWidth: true
                    Layout.preferredHeight: myDataRoot.topRowHeight

                    appTheme: theme
                    store: habitStore

                    todayModel: myDataRoot.todayModel
                    todayTotal: myDataRoot.todayTotal
                    todayDone: myDataRoot.todayDone

                    reloadToday: myDataRoot.reloadToday
                    reloadWeekly: myDataRoot.reloadWeekly
                    reloadGraph: myDataRoot.reloadGraph
                    reloadHighlights: myDataRoot.reloadHighlights
                }



                //CARD 2: Цитата дня
                Card {
                    Layout.row: 0
                    Layout.column: 1

                    Layout.fillWidth: true
                    Layout.preferredHeight: myDataRoot.topRowHeight

                    appTheme: theme
                    cornerRadius: 16
                    padding: 24

                    ColumnLayout {
                    anchors.fill: parent
                    spacing: 16

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 4

                        Text {
                            text: "Цитата дня"
                            font.pixelSize: 20
                            font.weight: Font.DemiBold
                            color: theme.textMain
                        }
                    }

                    Text {
                        text: "Мета — це напрямок, звичка — шлях. Йдеш не туди, де хочеш бути, а туди, що робиш щодня."
                        font.pixelSize: 16
                        color: theme.textSecondary
                        wrapMode: Text.WordWrap
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                    }
                }
            }

                //CARD 3: Завершено за тиждень
                WeeklyBlock {
                    Layout.row: 0
                    Layout.column: 2

                    Layout.fillWidth: true
                    Layout.preferredHeight: myDataRoot.topRowHeight

                    appTheme: theme
                    cornerRadius: 16
                    padding: 24

                    model: myDataRoot.weeklyModel
                    startDate: myDataRoot.startOfWeek
                    endDate: {
                        var end = new Date(myDataRoot.startOfWeek)
                        end.setDate(end.getDate() + 6)
                        return end
                    }

                    isUltraWide: rootWindow.isUltraWide
                }

                //CARD 4
                WeeklyVisualGraph {
                    Layout.row: 1
                    Layout.column: 0
                    Layout.columnSpan: 2

                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredHeight: 450

                    appTheme: theme
                    model: myDataRoot.weeklyGraphModel
                }

                //CARD 5-6
                BestWorstHabitsCard {
                    Layout.row: 1
                    Layout.column: 2
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredHeight: 450

                    appTheme: theme
                    worstData: myDataRoot.worstHabitData
                    bestData: myDataRoot.bestHabitData
                }
            }
        }
    }

    // Page 1: Всі звички
    Component {
        id: allHabitsPage

        AllHabitsPage {
            appTheme: theme
        }
    }

    // Page 2: Статистика
    Component {
        id: statsPage

        PageStatus {
            appTheme: theme
            store: habitStore        // C++ HabitStore из контекста
            habitsModel: habitModel  // твой ListModel с привычками
            selectedYear: currentYear
        }
    }


    // Page 3: Налаштування
    Component {
        id: settingsPage

        Item {
            Text {
                anchors.centerIn: parent
                text: "Тут буде сторінка 'Налаштування'"
                font.pixelSize: 22
                color: theme.textSecondary
            }
        }
    }

    // Page 4: Про додаток
    Component {
        id: aboutPage

        Item {
            Text {
                anchors.centerIn: parent
                text: "Тут буде сторінка 'Про додаток'"
                font.pixelSize: 22
                color: theme.textSecondary
            }
        }
    }
}

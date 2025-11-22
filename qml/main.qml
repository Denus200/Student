import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "components"
import "styles"

ApplicationWindow {
    id: rootWindow

    Theme { id: theme }

    visible: true
    width: 1365
    height: 768
    title: "Habit Tracker"

    // Current page: 0 = Мої дані, 1 = Всі звички, 2 = Статистика, 3 = Налаштування, 4 = Про додаток
    property int currentPage: 0

    background: Rectangle {
        color: theme.background
    }

    RowLayout {
        anchors.fill: parent
        spacing: 0

        // Left Sidebar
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

                // Avatar - large red circle
                Rectangle {
                    Layout.alignment: Qt.AlignHCenter
                    width: 80
                    height: 80
                    radius: width / 2
                    color: theme.primary
                }

                // Add habit button
                PrimaryButton {
                    Layout.alignment: Qt.AlignHCenter
                    Layout.preferredWidth: 198
                    text: "Додати звичку"
                    onClicked: {
                        console.log("Add habit clicked")
                    }
                }

                // Navigation buttons
                Column {
                    Layout.fillWidth: true
                    Layout.topMargin: 16
                    spacing: 4

                    SideNavButton {
                        text: "Мої дані"
                        active: currentPage === 0
                        onClicked: currentPage = 0
                    }

                    SideNavButton {
                        text: "Всі звички"
                        active: currentPage === 1
                        onClicked: currentPage = 1
                    }

                    SideNavButton {
                        text: "Статистика"
                        active: currentPage === 2
                        onClicked: currentPage = 2
                    }

                    SideNavButton {
                        text: "Налаштування"
                        active: currentPage === 3
                        onClicked: currentPage = 3
                    }

                    SideNavButton {
                        text: "Про додаток"
                        active: currentPage === 4
                        onClicked: currentPage = 4
                    }
                }

                // Spacer
                Item {
                    Layout.fillHeight: true
                }
            }
        }

        // Right content area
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
            width: parent.width
            height: parent.height
            contentWidth: availableWidth
            clip: true

            ColumnLayout {
                width: parent.width
                spacing: 24

                // Top row: 3 cards
                RowLayout {
                    Layout.fillWidth: true
                    spacing: 24

                    // Card 1: Вітаю вас / Ваші сьогоднішні цілі
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 380
                        color: theme.card
                        radius: 16
                        border.color: theme.cardBorder
                        border.width: 1

                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 24
                            spacing: 16

                            Text {
                                text: "Вітаю вас"
                                font.pixelSize: 20
                                font.bold: true
                                color: theme.textMain
                            }

                            Text {
                                text: "Ваші сьогоднішні цілі"
                                font.pixelSize: 16
                                color: theme.textSecondary
                            }

                            // Progress bar placeholder
                            Rectangle {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 4
                                color: "#E0E0E0"
                                radius: 2

                                Rectangle {
                                    width: parent.width * 0.6
                                    height: parent.height
                                    color: theme.primary
                                    radius: 2
                                }
                            }

                            // Habit checkboxes
                            Column {
                                Layout.fillWidth: true
                                spacing: 12

                                Repeater {
                                    model: ["Спорт", "Дизайн", "Кардіо", "Програмування", "Прогулянка", "Музика", "Інвестиції"]

                                    Row {
                                        spacing: 12

                                        CheckBox {
                                            checked: false
                                        }

                                        Text {
                                            text: modelData
                                            font.pixelSize: 14
                                            color: theme.textMain
                                            anchors.verticalCenter: parent.verticalCenter
                                        }
                                    }
                                }
                            }
                        }
                    }

                    // Card 2: Цитата дня
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 380
                        color: theme.card
                        radius: 16
                        border.color: theme.cardBorder
                        border.width: 1

                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 24
                            spacing: 16

                            Text {
                                text: "Цитата дня"
                                font.pixelSize: 20
                                font.bold: true
                                color: theme.textMain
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

                    // Card 3: Завершено за тиждень
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 380
                        color: theme.card
                        radius: 16
                        border.color: theme.cardBorder
                        border.width: 1

                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 24
                            spacing: 16

                            Text {
                                text: "Завершено за тиждень"
                                font.pixelSize: 20
                                font.bold: true
                                color: theme.textMain
                            }

                            // Habit list with week squares
                            Column {
                                Layout.fillWidth: true
                                spacing: 12

                                Repeater {
                                    model: [
                                        {name: "Спорт", colors: ["#4CAF50", "#4CAF50", "#FF9800", "#F44336", "#9E9E9E", "#4CAF50", "#4CAF50"]},
                                        {name: "Дизайн", colors: ["#4CAF50", "#4CAF50", "#4CAF50", "#4CAF50", "#4CAF50", "#FF9800", "#9E9E9E"]},
                                        {name: "Кардіо", colors: ["#F44336", "#9E9E9E", "#4CAF50", "#4CAF50", "#FF9800", "#4CAF50", "#4CAF50"]},
                                        {name: "Програмування", colors: ["#4CAF50", "#4CAF50", "#4CAF50", "#4CAF50", "#4CAF50", "#4CAF50", "#4CAF50"]},
                                        {name: "Прогулянка", colors: ["#4CAF50", "#FF9800", "#4CAF50", "#9E9E9E", "#4CAF50", "#4CAF50", "#F44336"]},
                                        {name: "Музика", colors: ["#9E9E9E", "#9E9E9E", "#F44336", "#4CAF50", "#4CAF50", "#4CAF50", "#4CAF50"]},
                                        {name: "Інвестиції", colors: ["#4CAF50", "#4CAF50", "#4CAF50", "#FF9800", "#4CAF50", "#4CAF50", "#4CAF50"]}
                                    ]

                                    Row {
                                        spacing: 12
                                        width: parent.width

                                        Text {
                                            text: modelData.name
                                            font.pixelSize: 14
                                            color: theme.textMain
                                            width: 120
                                            anchors.verticalCenter: parent.verticalCenter
                                        }

                                        Row {
                                            spacing: 4

                                            Repeater {
                                                model: modelData.colors

                                                Rectangle {
                                                    width: 12
                                                    height: 12
                                                    color: modelData
                                                    radius: 2
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }

                // Bottom row: 3 cards with different layout
                RowLayout {
                    Layout.fillWidth: true
                    spacing: 24

                    // Card 4: Візуальний графік звичок (wide left card)
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 2
                        Layout.preferredHeight: 280
                        color: theme.card
                        radius: 16
                        border.color: theme.cardBorder
                        border.width: 1

                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 24
                            spacing: 16

                            Text {
                                text: "Візуальний графік звичок"
                                font.pixelSize: 20
                                font.bold: true
                                color: theme.textMain
                            }

                            Item {
                                Layout.fillWidth: true
                                Layout.fillHeight: true

                                Text {
                                    anchors.centerIn: parent
                                    text: "Графік з'явиться, коли будуть дані"
                                    font.pixelSize: 16
                                    color: theme.textSecondary
                                }
                            }
                        }
                    }

                    // Right column: 2 cards stacked
                    ColumnLayout {
                        Layout.fillWidth: true
                        Layout.preferredWidth: 1
                        spacing: 24

                        // Card 5: Ви забиваєте про
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 128
                            color: theme.card
                            radius: 16
                            border.color: theme.cardBorder
                            border.width: 1

                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 20
                                spacing: 16

                                // Icon placeholder
                                Rectangle {
                                    Layout.preferredWidth: 60
                                    Layout.preferredHeight: 60
                                    color: "#E0E0E0"
                                    radius: 8
                                }

                                ColumnLayout {
                                    Layout.fillWidth: true
                                    spacing: 4

                                    Text {
                                        text: "Ви забиваєте про"
                                        font.pixelSize: 14
                                        color: theme.textSecondary
                                    }

                                    Text {
                                        text: "Спорт"
                                        font.pixelSize: 22
                                        font.bold: true
                                        color: theme.textMain
                                    }

                                    Text {
                                        text: "Не забувайте про нього"
                                        font.pixelSize: 12
                                        color: theme.textSecondary
                                    }
                                }
                            }
                        }

                        // Card 6: Найкраща звичка
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 128
                            color: theme.card
                            radius: 16
                            border.color: theme.cardBorder
                            border.width: 1

                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 20
                                spacing: 16

                                // Icon placeholder
                                Rectangle {
                                    Layout.preferredWidth: 60
                                    Layout.preferredHeight: 60
                                    color: "#E0E0E0"
                                    radius: 8
                                }

                                ColumnLayout {
                                    Layout.fillWidth: true
                                    spacing: 4

                                    Text {
                                        text: "Найкраща звичка"
                                        font.pixelSize: 14
                                        color: theme.textSecondary
                                    }

                                    Text {
                                        text: "Програмування"
                                        font.pixelSize: 22
                                        font.bold: true
                                        color: theme.textMain
                                    }

                                    Text {
                                        text: "Ви дотримуєтесь вже 128 днів"
                                        font.pixelSize: 12
                                        color: theme.textSecondary
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    // Page 1: Всі звички
    Component {
        id: allHabitsPage

        Item {
            Text {
                anchors.centerIn: parent
                text: "Тут буде сторінка 'Всі звички'"
                font.pixelSize: 22
                color: theme.textSecondary
            }
        }
    }

    // Page 2: Статистика
    Component {
        id: statsPage

        Item {
            Text {
                anchors.centerIn: parent
                text: "Тут буде сторінка 'Статистика'"
                font.pixelSize: 22
                color: theme.textSecondary
            }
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

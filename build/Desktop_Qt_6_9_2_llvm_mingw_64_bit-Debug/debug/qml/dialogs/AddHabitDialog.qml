import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "../components"
import "../styles"

Popup {
    id: root
    modal: true
    focus: true

    property var emojiList: [
           "🏃","🏋️","🚴","🧘‍♂️","📚","🎨",
           "💻","🎧","🎸","💰","🥗","🚰"
       ]

    width: Math.min(parent ? parent.width * 0.6 : 700, 700)
    height: parent ? parent.height * 0.9 : 600

    property string selectedEmoji: ""
    property var selectedDates: []

    background: Rectangle {
        radius: 16
        color: "#FFFFFF"
        border.color: "#E0E0E0"
        border.width: 1
    }

    x: parent ? (parent.width - width) / 2 : 200
    y: parent ? (parent.height - height) / 2 : 100

    Flickable {
        anchors.fill: parent
        anchors.margins: 24
        contentWidth: width
        contentHeight: contentColumn.height
        clip: true

        ScrollBar.vertical: ScrollBar {}

        ColumnLayout {
            id: contentColumn
            width: parent.width
            spacing: 16

            Text {
                text: "Нова звичка"
                font.pixelSize: 22
                font.bold: true
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 4

                Text {
                    text: "Назва звички"
                    font.pixelSize: 14
                }

                FormTextField {
                    id: habitNameField
                    Layout.fillWidth: true
                    placeholder: "Наприклад: Спорт"
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 4

                Text {
                    text: "Іконка (емодзі)"
                    font.pixelSize: 14
                }

                Text {
                    text: root.selectedEmoji === ""
                          ? "Нічого не обрано"
                          : "Обрано: " + root.selectedEmoji
                    font.pixelSize: 12
                    color: "#777777"
                }

                Flow {
                    id: emojiFlow
                    Layout.fillWidth: true
                    spacing: 6

                    Layout.preferredHeight: childrenRect.height

                    Repeater {
                        model: root.emojiList

                        Rectangle {
                            width: 44
                            height: 44
                            radius: 10
                            border.width: 2
                            border.color: root.selectedEmoji === modelData ? "#FF3B30" : "#CCCCCC"
                            color: root.selectedEmoji === modelData
                                   ? "#FF3B30"
                                   : (hoverArea.containsMouse ? "#F7F7F7" : "#FFFFFF")

                            Text {
                                anchors.centerIn: parent
                                text: modelData
                                font.pixelSize: 22
                                color: root.selectedEmoji === modelData ? "#FFFFFF" : "#333333"
                            }

                            MouseArea {
                                id: hoverArea
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: root.selectedEmoji = modelData
                            }
                        }
                    }
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 4

                Text {
                    text: "Частота"
                    font.pixelSize: 14
                }

                FormComboBox {
                    id: freqCombo
                    Layout.fillWidth: true
                    model: [
                        "Щоденно",
                        "Щотижнево (кожні 7 днів)",
                        "Щомісячно (кожного N числа)",
                        "Вибрати дати"
                    ]
                }
            }

            RowLayout {
                visible: freqCombo.currentIndex === 2
                spacing: 8

                Text {
                    text: "День місяця:"
                    font.pixelSize: 14
                }

                SpinBox {
                    id: monthlyDaySpin
                    from: 1
                    to: 31
                    value: 1
                }
            }

            ColumnLayout {
                visible: freqCombo.currentIndex === 3
                Layout.fillWidth: true
                spacing: 8

                DatePicker {
                    id: customDatePicker
                    Layout.fillWidth: true
                    height: 280

                    onDatesChanged: function(list) {
                        root.selectedDates = list
                    }
                }

                Text {
                    text: root.selectedDates.length === 0
                          ? "Обрані дати: немає"
                          : "Обрані дати: " + root.selectedDates.length + " днів"
                    font.pixelSize: 12
                    color: "#555555"
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                }

                CheckBox {
                    id: repeatWeeklyCheck
                    text: "Повторювати щотижня (за днями тижня)"
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 4

                Text {
                    text: "Тривалість"
                    font.pixelSize: 14
                }

                FormComboBox {
                    id: durationCombo
                    Layout.fillWidth: true
                    model: [
                        "Без обмежень",
                        "До кінця року",
                        "Стійка звичка (продовжувати далі)"
                    ]
                }
            }

            RowLayout {
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignRight
                spacing: 12

                Item {
                    Layout.fillWidth: true
                }

                PrimaryButton {
                    text: "Створити звичку"
                    onClicked: root.submit("active")
                    iconSource: "../icons/Add Icon.svg"
                }

                Button {
                    id: draftButton
                    text: "Чернетка"
                    implicitHeight: 44
                    padding: 16
                    hoverEnabled: true

                    background: Rectangle {
                        radius: 22
                        border.color: "#CCCCCC"
                        border.width: 1
                        color: draftButton.pressed
                               ? "#EEEEEE"
                               : (draftButton.hovered ? "#F7F7F7" : "#FFFFFF")
                    }

                    contentItem: Text {
                        text: draftButton.text
                        font.pixelSize: 14
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        color: "#555555"
                    }

                    onClicked: root.submit("draft")
                }

                Button {
                    id: archivedButton
                    text: "Архівувати"
                    implicitHeight: 44
                    padding: 16
                    hoverEnabled: true

                    background: Rectangle {
                        radius: 22
                        border.color: "#FFB020"
                        border.width: 1
                        color: archivedButton.pressed
                               ? "#FFE8C2"
                               : (archivedButton.hovered ? "#FFF4E0" : "#FFFFFF")
                    }

                    contentItem: Text {
                        text: archivedButton.text
                        font.pixelSize: 14
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        color: "#CC7A00"
                    }

                    onClicked: root.submit("archived")
                }

                Button {
                    id: cancelButton
                    text: "Скасувати"
                    implicitHeight: 44
                    padding: 16
                    hoverEnabled: true

                    background: Rectangle {
                        radius: 22
                        border.color: "#FF3B30"
                        border.width: 1
                        color: cancelButton.pressed
                               ? "#FFE5E1"
                               : (cancelButton.hovered ? "#FFF3F1" : "#FFFFFF")
                    }

                    contentItem: Text {
                        text: cancelButton.text
                        font.pixelSize: 14
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        color: "#FF3B30"
                    }

                    onClicked: root.close()
                }
            }
        }
    }

    function resetForm() {
        habitNameField.text = ""
        selectedEmoji = ""
        selectedDates = []
        freqCombo.currentIndex = 0
        monthlyDaySpin.value = 1
        repeatWeeklyCheck.checked = false
        durationCombo.currentIndex = 0
    }

    onOpened: resetForm()

    function submit(status) {
        var name = habitNameField.text.trim()
        if (name.length === 0) {
            console.log("Назва звички порожня")
            return
        }

        if (!status || status === "")
            status = "active"

        var emoji = selectedEmoji
        if (emoji === "")
            emoji = "✅"

        var freqKey = "daily"
        var intervalDays = 0
        var dayOfMonth = 0
        var datesList = []
        var weekdaysList = []
        var repeatWeekly = false

        var durationKey = "none"
        if (durationCombo.currentIndex === 1)
            durationKey = "year_end"
        else if (durationCombo.currentIndex === 2)
            durationKey = "continuous"

        if (freqCombo.currentIndex === 0) {
            freqKey = "daily"
            intervalDays = 1
        } else if (freqCombo.currentIndex === 1) {
            freqKey = "weekly"
            intervalDays = 7
        } else if (freqCombo.currentIndex === 2) {
            freqKey = "monthly"
            dayOfMonth = monthlyDaySpin.value
        } else {
            freqKey = "custom"
            datesList = root.selectedDates.slice()
            repeatWeekly = repeatWeeklyCheck.checked

            if (repeatWeekly && root.selectedDates.length > 0) {
                var used = {}
                for (var i = 0; i < root.selectedDates.length; ++i) {
                    var parts = root.selectedDates[i].split("-")
                    var d = new Date(parseInt(parts[0]),
                                     parseInt(parts[1]) - 1,
                                     parseInt(parts[2]))
                    var jsDay = d.getDay()
                    var w = jsDay === 0 ? 7 : jsDay
                    if (!used[w]) {
                        used[w] = true
                        weekdaysList.push(w)
                    }
                }
            }
        }

        habitStore.addHabit(
                    name,
                    emoji,
                    freqKey,
                    intervalDays,
                    dayOfMonth,
                    datesList,
                    repeatWeekly,
                    weekdaysList,
                    durationKey,
                    status
        )

        root.close()
        resetForm()
    }
}

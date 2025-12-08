import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "../../../components"
import "../../../styles"

Popup {
    id: root
    modal: true
    focus: true
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside

    property string habitId: ""
    property string nameText: ""
    property string statusKey: "active"

    signal saveRequested(string id, string newName, string newStatus)
    signal deleteRequested(string id)

    width: Math.min(parent ? parent.width * 0.6 : 480, 480)
    implicitHeight: contentColumn.implicitHeight + 48
    height: implicitHeight

    x: parent ? (parent.width  - width)  / 2 : 0
    y: parent ? (parent.height - height) / 2 : 0

    background: Rectangle {
        radius: 16
        color: "#FFFFFF"
        border.color: "#E0E0E0"
        border.width: 1
    }

    ColumnLayout {
        id: contentColumn
        anchors.fill: parent
        anchors.margins: 24
        spacing: 16

        Text {
            text: "Редагування звички"
            font.pixelSize: 20
            font.weight: Font.DemiBold
            color: "#222222"
            Layout.fillWidth: true
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 4

            Text {
                text: "Назва звички"
                font.pixelSize: 14
                color: "#444444"
            }

            FormTextField {
                id: nameField
                Layout.fillWidth: true
                text: root.nameText
                placeholder: "Наприклад: Спорт"
                onTextChanged: root.nameText = text
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 4

            Text {
                text: "Статус"
                font.pixelSize: 14
                color: "#444444"
            }

            ComboBox {
                id: statusCombo
                Layout.fillWidth: true
                model: [
                    "Активна",
                    "Призупинена",
                    "Чернетка",
                    "Архів"
                ]

                function statusIndexForStatus(s) {
                    if (s === "active")    return 0;
                    if (s === "paused")   return 1;
                    if (s === "draft")    return 2;
                    if (s === "archived") return 3;
                    return 0;
                }

                function statusKeyForIndex(i) {
                    if (i === 0) return "active";
                    if (i === 1) return "paused";
                    if (i === 2) return "draft";
                    if (i === 3) return "archived";
                    return "active";
                }

                Component.onCompleted: {
                    currentIndex = statusIndexForStatus(root.statusKey)
                }

                onCurrentIndexChanged: {
                    root.statusKey = statusKeyForIndex(currentIndex)
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.topMargin: 12
            spacing: 12

            Button {
                id: deleteButton
                text: "Видалити"
                Layout.preferredWidth: 110

                background: Rectangle {
                    radius: 22
                    color: "#FFE5E1"
                    border.color: "#FF3B30"
                    border.width: 1
                }

                contentItem: Text {
                    text: deleteButton.text
                    font.pixelSize: 14
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    color: "#FF3B30"
                }

                onClicked: {
                    root.deleteRequested(root.habitId)
                    root.close()
                }
            }

            Item { Layout.fillWidth: true }

            PrimaryButton {
                text: "Зберегти"
                onClicked: {
                    var newName = nameField.text.trim()
                    if (newName.length === 0)
                        return

                    // statusKey уже синхронизирован с ComboBox
                    root.saveRequested(root.habitId, newName, root.statusKey)
                    root.close()
                }
            }

            Button {
                id: cancelButton
                text: "Скасувати"
                Layout.preferredWidth: 110

                background: Rectangle {
                    radius: 22
                    color: "#F3F3F3"
                    border.color: "#DDDDDD"
                    border.width: 1
                }

                contentItem: Text {
                    text: cancelButton.text
                    font.pixelSize: 14
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    color: "#333333"
                }

                onClicked: root.close()
            }
        }
    }

    function openForHabit(habit) {
        if (!habit)
            return

        habitId   = habit.id
        nameText  = habit.name || ""
        statusKey = habit.status || "active"

        // обновим ComboBox
        if (statusCombo) {
            statusCombo.currentIndex = statusCombo.statusIndexForStatus(statusKey)
        }

        root.open()
    }
}

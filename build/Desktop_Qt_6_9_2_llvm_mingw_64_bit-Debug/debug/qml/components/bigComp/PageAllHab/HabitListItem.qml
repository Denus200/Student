import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: root
    implicitWidth: 240
    implicitHeight: 56

    property var appTheme
    property var habit

    signal editRequested(var habit)
    signal statusChangeRequested(string id, string newStatus, string actionLabel)

    radius: 12

    property bool hovered: false
    property bool pressed: false

    color: pressed ? (appTheme ? appTheme.modeActiveBackground : "#FFE5E2")
         : (hovered ? (appTheme ? appTheme.itemHoverBackground : "#FFF3F1")
                    : (appTheme ? appTheme.card : "#FFFFFF"))

    border.color: appTheme ? appTheme.border : "#E0E0E0"
    border.width: 1

    Behavior on color {
        ColorAnimation { duration: 120 }
    }

    RowLayout {
        anchors.fill: parent
        anchors.margins: 12
        spacing: 8

        Text {
            text: habit.icon
            font.pixelSize: 18
            verticalAlignment: Text.AlignVCenter
        }

        Text {
            text: habit.name
            font.pixelSize: 14
            color: appTheme ? appTheme.textMain : "#333333"
            Layout.fillWidth: true
            elide: Text.ElideRight
            verticalAlignment: Text.AlignVCenter
        }

        Image {
            source: "../../../icons/Edit Icon.svg"
            width: 18
            height: 18
            fillMode: Image.PreserveAspectFit
            opacity: 0.5 // Чуть приглушим иконку
        }
    }

    Menu {
        id: contextMenu

        MenuItem {
            text: "Активувати"
            visible: habit.status !== "active"
            height: visible ? implicitHeight : 0
            onTriggered: root.statusChangeRequested(habit.id, "active", "активувати звичку")
        }
        MenuItem {
            text: "Призупинити"
            visible: habit.status !== "paused"
            height: visible ? implicitHeight : 0
            onTriggered: root.statusChangeRequested(habit.id, "paused", "призупинити звичку")
        }
        MenuItem {
            text: "У чернетку"
            visible: habit.status !== "draft"
            height: visible ? implicitHeight : 0
            onTriggered: root.statusChangeRequested(habit.id, "draft", "перенести у чернетки")
        }
        MenuItem {
            text: "До архіву"
            visible: habit.status !== "archived"
            height: visible ? implicitHeight : 0
            onTriggered: root.statusChangeRequested(habit.id, "archived", "перемістити в архів")
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton

        onPressed:  root.pressed = true
        onReleased: root.pressed = false
        onCanceled: root.pressed = false

        onEntered: root.hovered = true
        onExited:  root.hovered = false

        onClicked: function(mouse) {
            if (mouse.button === Qt.LeftButton) {
                root.editRequested(root.habit)
            } else if (mouse.button === Qt.RightButton) {
                contextMenu.open()
            }
        }
    }
}

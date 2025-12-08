import QtQuick 2.15
import QtQuick.Controls 2.15
import "../styles"

Button {
    id: control

    Theme { id: theme }

    property alias iconSource: buttonIcon.source

    implicitWidth: 180
    implicitHeight: 48

    background: Rectangle {
        color: control.pressed ? Qt.darker(theme.primary, 1.2) : theme.primary
        radius: theme.radiusButton

        Behavior on color {
            ColorAnimation { duration: 150 }
        }

        opacity: control.pressed ? 0.8 : 1.0
        Behavior on opacity {
            NumberAnimation { duration: 100 }
        }
    }

    contentItem: Row {
        spacing: 8
        anchors.centerIn: parent

        Image {
            id: buttonIcon
            width: 20
            height: 20
            visible: source !== ""
            anchors.verticalCenter: parent.verticalCenter
        }

        Text {
            text: control.text
            font.pixelSize: theme.fontBody
            font.family: theme.fontFamily
            color: theme.primaryText
            anchors.verticalCenter: parent.verticalCenter
        }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor

        onPressed: function(mouse) {
            mouse.accepted = false
        }
    }

}

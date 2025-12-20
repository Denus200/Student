import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "../styles"

Item {
    id: root

    Theme { id: theme }

    property string text: ""
    property string iconSource: ""
    property bool active: false

    property color iconColor: active ? theme.sidebarTextActive : theme.sidebarText

    signal clicked()

    width: parent ? parent.width : 200
    height: 48

    Rectangle {
        id: background
        anchors.fill: parent
        anchors.leftMargin: 8
        anchors.rightMargin: 8
        radius: 8
        color: "transparent"
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 16
        anchors.rightMargin: 16
        spacing: 12

        Image {
            id: buttonIcon
            Layout.preferredWidth: 24
            Layout.preferredHeight: 24
            visible: source !== ""
            source: root.iconSource
        }

        Text {
            id: buttonText
            Layout.fillWidth: true
            text: root.text
            font.pixelSize: theme.fontBody
            font.family: theme.fontFamily
            color: theme.sidebarText
            verticalAlignment: Text.AlignVCenter
        }
    }

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor

        onEntered: if (!root.active) root.state = "hovered"
        onExited:  if (!root.active) root.state = "normal"

        onClicked: root.clicked()
    }

    states: [
        State {
            name: "normal"
            PropertyChanges { target: background; color: "transparent" }
            PropertyChanges { target: buttonText; color: theme.sidebarText }
        },
        State {
            name: "hovered"
            PropertyChanges { target: background; color: theme.sidebarHover }
            PropertyChanges { target: buttonText; color: theme.sidebarText }
        },
        State {
            name: "active"
            when: root.active
            PropertyChanges { target: background; color: theme.sidebarActiveBackground }
            PropertyChanges { target: buttonText; color: theme.sidebarTextActive }
        }
    ]

    transitions: [
        Transition {
            from: "*"; to: "*"
            ColorAnimation { target: background; property: "color"; duration: 200 }
            ColorAnimation { target: buttonText; property: "color"; duration: 200 }
        }
    ]

    Component.onCompleted: state = active ? "active" : "normal"
}

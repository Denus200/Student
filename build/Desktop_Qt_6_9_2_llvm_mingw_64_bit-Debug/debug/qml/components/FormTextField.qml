import QtQuick 2.15
import QtQuick.Controls 2.15

Item {
    id: root

    property alias text: input.text
    property string placeholder: ""
    property int radius: 8
    property int padding: 12
    property int fontSize: 14

    implicitHeight: 44
    implicitWidth: 200

    Rectangle {
        id: bg
        anchors.fill: parent
        radius: root.radius
        color: "white"
        border.width: 1
        border.color: input.activeFocus ? "#FF3B30" : "#000000"
    }

    Text {
        id: placeholderText
        text: root.placeholder
        anchors.fill: parent
        anchors.leftMargin: root.padding
        anchors.rightMargin: root.padding
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: Text.AlignHCenter
        color: "#999999"
        visible: input.text.length === 0 && !input.activeFocus
    }

    TextField {
        id: input
        anchors.fill: parent
        anchors.leftMargin: root.padding
        anchors.rightMargin: root.padding
        font.pixelSize: root.fontSize
        background: null
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter

        placeholderText: ""
    }

    Connections {
        target: input
        function onActiveFocusChanged() {
            placeholderText.visible = input.text.length === 0 && !input.activeFocus
        }
        function onTextChanged() {
            placeholderText.visible = input.text.length === 0 && !input.activeFocus
        }
    }

}

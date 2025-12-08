import QtQuick 2.15
import QtQuick.Controls 2.15

Button {
    id: btn

    implicitHeight: 40
    implicitWidth: 110

    background: Rectangle {
        radius: 8
        border.color: "#BBBBBB"
        border.width: 1
        color: "#F6F6F6"
    }

    contentItem: Text {
        text: btn.text
        font.pixelSize: 14
        color: "#444"
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: Text.AlignHCenter
    }
}

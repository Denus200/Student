import QtQuick 2.15
import QtQuick.Controls 2.15
import "../styles"

Button {
    id: btn

    Theme { id: theme }

    implicitHeight: 40
    implicitWidth: 110

    background: Rectangle {
        radius: 8
        border.color: theme.border
        border.width: 1
        color: theme.background
    }

    contentItem: Text {
        text: btn.text
        font.pixelSize: 14
        color: theme.textMain
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: Text.AlignHCenter
    }
}

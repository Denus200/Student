import QtQuick 2.15

Rectangle {
    id: root

    property var appTheme: null

    property int padding: 24
    property int cornerRadius: 16

    radius: cornerRadius
    color: appTheme ? appTheme.card : "#FFFFFF"
    border.width: 1
    border.color: appTheme ? appTheme.cardBorder : "#D0D0D0"

    clip: true

    Item {
        id: contentItem
        anchors.fill: parent
        anchors.margins: padding
    }

    default property alias content: contentItem.children
}

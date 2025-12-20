import QtQuick 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: bar

    property var appTheme: null

    property int total: 0
    property int done: 0

    property color trackColor: appTheme ? appTheme.border : "#E0E0E0"
    property color fillColor: appTheme ? appTheme.primary : "#FF3B30"
    property int radiusValue: 2

    Layout.fillWidth: true
    implicitHeight: 4

    color: trackColor
    radius: radiusValue

    Rectangle {
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom

        width: bar.total > 0
               ? bar.width * (bar.done / (1.0 * bar.total))
               : 0

        color: bar.fillColor
        radius: bar.radiusValue

        Behavior on width { NumberAnimation { duration: 200 } }
    }
}

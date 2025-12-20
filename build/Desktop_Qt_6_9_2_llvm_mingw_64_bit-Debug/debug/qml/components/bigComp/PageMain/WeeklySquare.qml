import QtQuick 2.15

Rectangle {
    id: root

    property var appTheme: null

    radius: 6

    property int state: 0
    property int size: 20

    implicitWidth: size
    implicitHeight: size

    width: implicitWidth
    height: implicitHeight

    color: {
        switch (state) {
        case 2:  return "#4CAF50";
        case 3:  return "#F44336";

        case 0:  return appTheme ? appTheme.border : "#E0E0E0";

        case 1:  return appTheme ? appTheme.textSecondary : "#555555";

        default: return appTheme ? appTheme.border : "#E0E0E0";
        }
    }

    Rectangle {
        visible: root.state === 1
        anchors.centerIn: parent
        width: parent.width * 0.6
        height: 3
        radius: 2
        color: "#FFFFFF99"
    }
}

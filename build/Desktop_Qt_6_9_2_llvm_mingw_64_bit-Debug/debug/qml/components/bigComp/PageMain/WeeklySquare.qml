import QtQuick 2.15

Rectangle {
    id: root
    radius: 6

    property int state: 0
    property int size: 20

    implicitWidth: size
    implicitHeight: size

    width: implicitWidth
    height: implicitHeight

    color: {
        switch (state) {
        case 2:  return "#4BB543";
        case 3:  return "#EB3B5A";
        case 0:  return "#C6CBD4";
        case 1:  return "#2F3542";
        default: return "#C6CBD4";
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

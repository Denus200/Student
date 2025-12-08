import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    id: root

    property string habitId: ""
    property string name: ""
    property string icon: ""
    property string dateIso: ""
    property bool done: false

    property bool hovered: false

    signal toggled(string id, bool done)

    width: parent ? parent.width : implicitWidth
    height: contentRow.implicitHeight

    RowLayout {
        id: contentRow
        anchors.fill: parent
        spacing: 12

        Text {
            Layout.fillWidth: true
            text: (root.icon || "") + "  " + root.name
            font.pixelSize: 18
            color: root.hovered ? "#000000" : "#404040"
            elide: Text.ElideRight
            verticalAlignment: Text.AlignVCenter
        }

        CheckBox {
            id: cb
            Layout.preferredWidth: 24
            Layout.preferredHeight: 24

            checked: root.done
            onToggled: {
                console.log("HabitCheckRow: CLICK", root.habitId, "was", root.done, "now", checked)
                var newDone = checked
                root.done = newDone
                root.toggled(root.habitId, newDone)
            }

            indicator: Rectangle {
                implicitWidth: 24
                implicitHeight: 24
                radius: 4
                border.width: 1
                border.color: "#404040"
                color: cb.checked ? "#4CAF50" : "#FFFFFF"

                Rectangle {
                    anchors.left: parent.left
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    width: parent.width / 2
                    radius: 4
                    visible: root.hovered && !cb.checked
                    color: "#F44336"
                }

                Text {
                    anchors.centerIn: parent
                    text: "✓"
                    visible: cb.checked
                    color: "#FFFFFF"
                    font.pixelSize: 16
                    font.bold: true
                }
            }

            contentItem: Item {}
        }
    }
}

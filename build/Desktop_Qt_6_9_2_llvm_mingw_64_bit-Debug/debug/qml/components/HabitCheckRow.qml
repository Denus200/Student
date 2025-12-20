import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    id: root

    property var appTheme: null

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

            color: root.hovered ?
                   (appTheme ? appTheme.textMain : "#000000") :
                   (appTheme ? appTheme.textSecondary : "#404040")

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
                border.color: appTheme ? appTheme.textSecondary : "#404040"

                color: cb.checked ? (appTheme ? appTheme.primaryCheck : "#4CAF50") : (appTheme ? appTheme.card : "#FFFFFF")

                Rectangle {
                    anchors.left: parent.left
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    width: parent.width / 2
                    radius: 4
                    visible: root.hovered && !cb.checked
                    color: appTheme ? appTheme.modeActiveBackground : "#FFE5E1"
                }

                Text {
                    anchors.centerIn: parent
                    text: "✓"
                    visible: cb.checked
                    color: appTheme ? appTheme.primaryText : "#FFFFFF"
                    font.pixelSize: 16
                    font.bold: true
                }
            }

            contentItem: Item {}
        }
    }
}

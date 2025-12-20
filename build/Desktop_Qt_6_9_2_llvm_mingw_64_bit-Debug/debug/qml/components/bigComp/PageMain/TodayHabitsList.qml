import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import ".."
import "../.."

Item {
    id: root

    property var appTheme: null

    property var habits: []
    property string dateIso: ""

    signal itemToggled(string id, bool done)

    WheelHandler {
        id: wheelBlocker
        acceptedDevices: PointerDevice.Mouse
        onWheel: (event) => { event.accepted = true }
    }

    ListView {
        id: listView
        anchors.fill: parent
        clip: true
        spacing: 8
        model: root.habits || []

        boundsBehavior: Flickable.StopAtBounds

        ScrollBar.vertical: ScrollBar {
            policy: ScrollBar.AlwaysOff
            visible: false
            interactive: false
        }

        delegate: HabitCheckRow {
            width: ListView.view ? ListView.view.width : parent.width

            appTheme: root.appTheme

            habitId: modelData.id
            name: modelData.name
            icon: modelData.icon
            done: modelData.done
            dateIso: root.dateIso

            onToggled: function(id, done) {
                root.itemToggled(id, done)
            }
        }
    }
}

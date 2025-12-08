import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "../styles"

Popup {
    id: root
    modal: true
    focus: true
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside

    property string titleText: "Підтвердження"
    property string messageText: ""
    property alias dontAskChecked: dontAskCheck.checked

    signal accepted()
    signal cancelled()

    width: Math.min(parent ? parent.width - 64 : 420, 420)
    implicitHeight: contentColumn.implicitHeight + 48
    height: implicitHeight

    x: parent ? (parent.width  - width)  / 2 : 0
    y: parent ? (parent.height - height) / 2 : 0

    background: Rectangle {
        radius: 16
        color: "#FFFFFF"
        border.color: "#E0E0E0"
        border.width: 1
    }

    ColumnLayout {
        id: contentColumn
        anchors.fill: parent
        anchors.margins: 24
        spacing: 16

        Text {
            text: root.titleText
            font.pixelSize: 18
            font.weight: Font.DemiBold
            color: "#222222"
            Layout.fillWidth: true
        }

        Text {
            text: root.messageText
            wrapMode: Text.WordWrap
            font.pixelSize: 14
            color: "#555555"
            Layout.fillWidth: true
        }

        CheckBox {
            id: dontAskCheck
            text: "Більше не питати"
            font.pixelSize: 13
            Layout.fillWidth: true
        }

        RowLayout {
            Layout.alignment: Qt.AlignRight
            Layout.fillWidth: true
            spacing: 12

            Button {
                id: cancelButton
                text: "Скасувати"
                Layout.preferredWidth: 120

                background: Rectangle {
                    radius: 22
                    color: "#F3F3F3"
                    border.color: "#DDDDDD"
                    border.width: 1
                }

                contentItem: Text {
                    text: cancelButton.text
                    font.pixelSize: 14
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    color: "#333333"
                }

                onClicked: {
                    root.cancelled()
                    root.close()
                }
            }

            Button {
                id: okButton
                text: "Так"
                Layout.preferredWidth: 120

                background: Rectangle {
                    radius: 22
                    color: "#FF3B30"
                }

                contentItem: Text {
                    text: okButton.text
                    font.pixelSize: 14
                    font.weight: Font.DemiBold
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    color: "white"
                }

                onClicked: {
                    root.accepted()
                    root.close()
                }
            }
        }
    }
}

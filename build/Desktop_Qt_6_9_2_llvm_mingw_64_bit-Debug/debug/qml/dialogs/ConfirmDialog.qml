import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "../styles"

Popup {
    id: root
    modal: true
    focus: true
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside

    Theme { id: theme }

    property string titleText: "Підтвердження"
    property string messageText: ""
    property alias dontAskChecked: dontAskCheck.checked

    property bool showDontAsk: true

    signal accepted()
    signal cancelled()

    width: Math.min(parent ? parent.width - 64 : 420, 420)
    implicitHeight: contentColumn.implicitHeight + 48
    height: implicitHeight

    x: parent ? (parent.width  - width)  / 2 : 0
    y: parent ? (parent.height - height) / 2 : 0

    background: Rectangle {
        radius: 16
        color: theme.card
        border.color: theme.border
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
            color: theme.textMain
            Layout.fillWidth: true
        }

        Text {
            text: root.messageText
            wrapMode: Text.WordWrap
            font.pixelSize: 14
            color: theme.textSecondary
            Layout.fillWidth: true
        }

        CheckBox {
            id: dontAskCheck
            text: "Більше не питати"
            font.pixelSize: 13
            Layout.fillWidth: true

            visible: root.showDontAsk

            contentItem: Text {
                text: dontAskCheck.text
                font: dontAskCheck.font
                color: theme.textMain
                verticalAlignment: Text.AlignVCenter
                leftPadding: dontAskCheck.indicator.width + dontAskCheck.spacing
            }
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
                    color: theme.background
                    border.color: theme.border
                    border.width: 1
                }

                contentItem: Text {
                    text: cancelButton.text
                    font.pixelSize: 14
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    color: theme.textMain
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
                    color: theme.primary
                }

                contentItem: Text {
                    text: okButton.text
                    font.pixelSize: 14
                    font.weight: Font.DemiBold
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    color: theme.primaryText
                }

                onClicked: {
                    root.accepted()
                    root.close()
                }
            }
        }
    }
}

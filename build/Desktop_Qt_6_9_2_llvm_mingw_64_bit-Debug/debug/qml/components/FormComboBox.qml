import QtQuick 2.15
import QtQuick.Controls 2.15

ComboBox {
    id: root

    implicitHeight: 44
    font.pixelSize: 14

    background: Rectangle {
        radius: 8
        color: "white"
        border.width: 1
        border.color: root.activeFocus ? "#FF3B30" : "#000000"
    }

    contentItem: Text {
        text: root.displayText
        font.pixelSize: 14
        leftPadding: 12
        verticalAlignment: Text.AlignVCenter
        color: "#333333"
    }

    delegate: ItemDelegate {
        width: root.width
        height: 40

        contentItem: Text {
            text: modelData
            font.pixelSize: 14
            color: "#333333"
            verticalAlignment: Text.AlignVCenter
            leftPadding: 12
        }

        background: Rectangle {
            color: parent.highlighted ? "#FFE5E1" : (parent.hovered ? "#FFF3F1" : "white")
        }

        highlighted: root.highlightedIndex === index
        hoverEnabled: true
    }

    popup: Popup {
        y: root.height + 2
        width: root.width
        implicitHeight: contentItem.implicitHeight
        padding: 4

        contentItem: ListView {
            clip: true
            implicitHeight: contentHeight
            model: root.popup.visible ? root.delegateModel : null
            currentIndex: root.highlightedIndex

            ScrollIndicator.vertical: ScrollIndicator { }
        }

        background: Rectangle {
            color: "white"
            border.color: "#000000"
            border.width: 1
            radius: 6
        }
    }
}

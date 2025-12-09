import QtQuick 2.15
import QtQuick.Controls 2.15

ComboBox {
    id: root

    // Добавляем доступ к теме
    property var appTheme: null

    implicitHeight: 44
    font.pixelSize: 14

    background: Rectangle {
        radius: 8
        color: appTheme ? appTheme.card : "white"
        border.width: 1
        border.color: root.activeFocus ?
                      (appTheme ? appTheme.primary : "#FF3B30") :
                      (appTheme ? appTheme.inputBorder : "#000000")
    }

    contentItem: Text {
        text: root.displayText
        font.pixelSize: 14
        leftPadding: 12
        verticalAlignment: Text.AlignVCenter
        color: appTheme ? appTheme.textMain : "#333333"
    }

    delegate: ItemDelegate {
        width: root.width
        height: 40

        contentItem: Text {
            text: modelData
            font.pixelSize: 14
            color: appTheme ? appTheme.textMain : "#333333"
            verticalAlignment: Text.AlignVCenter
            leftPadding: 12
        }

        background: Rectangle {
            // ЛОГИКА ПОДСВЕТКИ (Hover / Highlight)
            color: parent.highlighted ?
                   (appTheme ? appTheme.modeActiveBackground : "#FFE5E1") :
                   (parent.hovered ? (appTheme ? appTheme.itemHoverBackground : "#FFF3F1") : (appTheme ? appTheme.card : "white"))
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
            color: appTheme ? appTheme.card : "white"
            border.color: appTheme ? appTheme.inputBorder : "#000000"
            border.width: 1
            radius: 6
        }
    }
}

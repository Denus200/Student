import QtQuick 2.15
import QtQuick.Controls 2.15

Item {
    id: root

    // Добавляем доступ к теме
    property var appTheme: null

    property alias text: input.text
    property string placeholder: ""
    property int radius: 8
    property int padding: 12
    property int fontSize: 14

    implicitHeight: 44
    implicitWidth: 200

    Rectangle {
        id: bg
        anchors.fill: parent
        radius: root.radius

        // ФОН: Если есть тема, берем из неё, иначе белый
        color: appTheme ? appTheme.card : "white"

        border.width: 1
        // РАМКА: Активная — primary, неактивная — inputBorder
        border.color: input.activeFocus ?
                      (appTheme ? appTheme.primary : "#FF3B30") :
                      (appTheme ? appTheme.inputBorder : "#000000")
    }

    Text {
        id: placeholderText
        text: root.placeholder
        anchors.fill: parent
        anchors.leftMargin: root.padding
        anchors.rightMargin: root.padding
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: Text.AlignHCenter

        // ЦВЕТ ПЛЕЙСХОЛДЕРА
        color: appTheme ? appTheme.textPlaceholder : "#999999"

        visible: input.text.length === 0 && !input.activeFocus
    }

    TextField {
        id: input
        anchors.fill: parent
        anchors.leftMargin: root.padding
        anchors.rightMargin: root.padding
        font.pixelSize: root.fontSize

        // ЦВЕТ ТЕКСТА
        color: appTheme ? appTheme.textMain : "#000000"

        background: null
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter

        placeholderText: ""
    }

    Connections {
        target: input
        function onActiveFocusChanged() {
            placeholderText.visible = input.text.length === 0 && !input.activeFocus
        }
        function onTextChanged() {
            placeholderText.visible = input.text.length === 0 && !input.activeFocus
        }
    }
}

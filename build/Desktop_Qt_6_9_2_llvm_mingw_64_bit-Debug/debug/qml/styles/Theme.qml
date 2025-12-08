import QtQuick 2.15

QtObject {
    id: theme

    // Colors
    property color background: "#F5F5F5"              // общий фон приложения
    property color sidebar: "#D9D9D9"                 // фон бокового меню
    property color sidebarHover: "#C0C0C0"            // hover по пункту меню
    property color sidebarActiveBackground: "#FFFFFF" // активный пункт
    property color sidebarText: "#111111"
    property color sidebarTextActive: "#FF3B30"

    property color card: "#FFFFFF"                    // карточки/панели справа
    property color cardBorder: "#000000"                    // карточки/панели справа
    property color primary: "#FF3B30"                 // основная кнопка/акцент
    property color primaryText: "#FFFFFF"             // текст на primary-кнопке
    property color textMain: "#111111"
    property color textSecondary: "#555555"
    property color border: "#E0E0E0"

    // Metrics
    property int radiusCard: 16
    property int radiusButton: 20
    property int padding: 16
    property int sidebarWidth: 230

    // Fonts
    property string fontFamily: "Inter, Roboto, Segoe UI"
    property int fontTitle: 22
    property int fontSubtitle: 18
    property int fontBody: 14
}

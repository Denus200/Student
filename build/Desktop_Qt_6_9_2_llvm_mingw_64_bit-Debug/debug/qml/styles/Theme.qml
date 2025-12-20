import QtQuick 2.15

QtObject {
    id: theme

    property int currentThemeIndex: settingsStore ? settingsStore.themeIndex : 0
    property bool enableAnimations: true
    property bool confirmDelete: true

    property var themes: [
        { // 0: Стандарт
            primary: "#FF3B30", bg: "#F5F5F5", sidebar: "#E0E0E0",
            hover: "#FFE5E2", active: "#FFCDC9", text: "#111111"
        },
        { // 1: Океан
            primary: "#42A5F5", bg: "#F0F8FF", sidebar: "#E3F2FD",
            hover: "#E3F2FD", active: "#BBDEFB", text: "#0D1B2A"
        },
        { // 2: Ліс
            primary: "#4CAF50", bg: "#F1F8E9", sidebar: "#E8F5E9",
            hover: "#E8F5E9", active: "#C8E6C9", text: "#1B5E20"
        },
        { // 3: Захід
            primary: "#FF9800", bg: "#FFF3E0", sidebar: "#FFE0B2",
            hover: "#FFF3E0", active: "#FFCC80", text: "#E65100"
        },
        { // 4: Магія
            primary: "#9C27B0", bg: "#F3E5F5", sidebar: "#E1BEE7",
            hover: "#F3E5F5", active: "#CE93D8", text: "#4A148C"
        },
        { // 5: Лимон
            primary: "#FBC02D", bg: "#FFFDE7", sidebar: "#FFF9C4",
            hover: "#FFF9C4", active: "#FFF59D", text: "#F57F17"
        }
    ]

    readonly property var current: themes[currentThemeIndex] || themes[0]

    property color primary: current.primary
    property color primaryText: "#FFFFFF"
    property color primaryCheck: current.primary

    property color background: current.bg
    property color card: "#FFFFFF"
    property color border: "#E0E0E0"
    property color cardBorder: "#E0E0E0"

    property color sidebar: current.sidebar
    property color sidebarHover: Qt.darker(sidebar, 1.05)
    property color sidebarActiveBackground: "#FFFFFF"

    property color sidebarText: "#444444"
    property color sidebarTextActive: primary


    property color textMain: "#111111"
    property color textSecondary: "#555555"
    property color textPlaceholder: "#999999"


    property color inputBorder: textSecondary
    property color inputBorderActive: primary


    property color itemHoverBackground: current.hover
    property color modeActiveBackground: current.active

    property color modeActiveBorder: "transparent"
    property color modeInactiveBackground: "transparent"
    property color modeInactiveBorder: border

    property color modeIconActive: primary
    property color modeIconInactive: textSecondary


    property color danger: "#FF3B30"
    property color success: "#66BB6A"

    property var graphColors: [
        primary,
        "#66BB6A", // Green
        "#EF5350", // Red
        "#AB47BC", // Purple
        "#26C6DA", // Cyan
        "#FFA726", // Orange
        "#8D6E63", // Brown
        "#78909C"  // Blue Grey
    ]

    property int radiusCard: 16
    property int radiusButton: 20
    property int padding: 16
    property int sidebarWidth: 230

    property string fontFamily: "Inter, Roboto, Segoe UI"
    property int fontTitle: 22
    property int fontSubtitle: 18
    property int fontBody: 14
}

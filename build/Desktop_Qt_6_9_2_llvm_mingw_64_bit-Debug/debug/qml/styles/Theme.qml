import QtQuick 2.15

QtObject {
    id: theme

    // =========================================================
    //    1. ГЛОБАЛЬНЫЕ НАСТРОЙКИ (БУДУЩИЕ ПЕРЕКЛЮЧАТЕЛИ)
    // =========================================================
    // Эти переменные мы потом привяжем к C++ SettingsStore
    property bool enableAnimations: true
    property bool confirmDelete: true

    // 0 = Стандарт (Красный), 1 = Океан, 2 = Темная и т.д.
    property int currentThemeIndex: 0


    // =========================================================
    //    2. ОСНОВНЫЕ ЦВЕТА ИНТЕРФЕЙСА
    // =========================================================

    // Фоны
    property color background: "#F5F5F5"           // Общий фон приложения
    property color card: "#FFFFFF"                 // Фон карточек и панелей

    // Боковое меню (Sidebar)
    property color sidebar: "#D9D9D9"
    property color sidebarHover: "#C0C0C0"
    property color sidebarActiveBackground: "#FFFFFF"
    property color sidebarText: "#111111"
    property color sidebarTextActive: "#FF3B30"

    // Акцентный цвет (Кнопки, активные поля, иконки)
    property color primary: "#FF3B30"
    property color primaryText: "#FFFFFF"

    // Тексты
    property color textMain: "#111111"             // Заголовки, основной текст
    property color textSecondary: "#555555"        // Подписи, неактивный текст
    property color textPlaceholder: "#999999"      // Плейсхолдеры в полях ввода

    // Рамки и разделители
    property color border: "#E0E0E0"               // Легкие разделители
    property color cardBorder: "#000000"           // Контур карточек (как сейчас)
    property color inputBorder: "#000000"          // Контур полей ввода (неактивный)
    property color inputBorderActive: "#FF3B30"    // Контур полей ввода (активный)

    // Элементы управления (Табы, фильтры, наведение)
    property color modeActiveBackground: "#FFE5E2" // Бледно-красный фон (выбрано)
    property color modeActiveBorder: "transparent"
    property color modeInactiveBackground: "transparent"
    property color modeInactiveBorder: "#E0E0E0"
    property color modeIconActive: "#FF3B30"
    property color modeIconInactive: "#555555"

    // Hover эффекты для списков
    property color itemHoverBackground: "#FFF3F1"  // Легкий красный оттенок при наведении


    // =========================================================
    //    3. ПАЛИТРА ДЛЯ ГРАФИКОВ (ЧТОБЫ НЕ ХАРДКОДИТЬ)
    // =========================================================
    property var graphColors: [
        "#66BB6A", // Зеленый
        "#EF5350", // Красный
        "#42A5F5", // Синий
        "#FFA726", // Оранжевый
        "#AB47BC", // Фиолетовый
        "#26C6DA", // Бирюзовый
        "#8D6E63", // Коричневый
        "#78909C"  // Серый
    ]


    // =========================================================
    //    4. РАЗМЕРЫ И ОТСТУПЫ (METRICS)
    // =========================================================
    property int radiusCard: 16
    property int radiusButton: 20
    property int padding: 16
    property int sidebarWidth: 230


    // =========================================================
    //    5. ШРИФТЫ
    // =========================================================
    property string fontFamily: "Inter, Roboto, Segoe UI"
    property int fontTitle: 22
    property int fontSubtitle: 18
    property int fontBody: 14
}

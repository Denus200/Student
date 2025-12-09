import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import ".."
import "../.."
import "../../../"

Item {
    id: root

    Component.onCompleted: {
        console.log("PageStatus habitStore:", habitStore)
    }


    // === Входные данные от main ===
    property var appTheme      // передай сюда свой theme
    property var habitsModel   // модель привычек
    property int selectedYear: 2025
    property var store

    onSelectedYearChanged: {
        if (modeLoader.item && "selectedYear" in modeLoader.item)
            modeLoader.item.selectedYear = selectedYear
    }

    // 0 - Карточки, 1 - Календарь, 2 - Графики
    property int mode: 0

    anchors.fill: parent

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 16

        // ----- Верхняя панель -----
        RowLayout {
            Layout.fillWidth: true
            spacing: 24

            // Заголовок
            Text {
                text: qsTr("Статистика")
                font.pixelSize: 28
                font.bold: true
                color: appTheme ? appTheme.textMain : "#111"
            }

            Item { Layout.fillWidth: true }  // растягивает пространство

            // --- Переключатель режимов ---
            RowLayout {
                id: modeSwitcher
                spacing: 8

                ListModel {
                        id: modeModel
                        ListElement {icon: "../../../icons/grid.svg";  modeId: 0 }
                        ListElement {icon: "../../../icons/list.svg";  modeId: 1 }
                        ListElement {icon: "../../../icons/free-icon-graph-2567990.png"; modeId: 2 }
                }
                Repeater {
                        model: modeModel

                        delegate: Rectangle {
                            id: tabButton

                            readonly property bool active: root.mode === modeId

                            width: 48
                            height: 48
                            radius: 12

                            color: active ? appTheme.modeActiveBackground : appTheme.modeInactiveBackground
                            border.color: active ? appTheme.modeActiveBorder : appTheme.modeInactiveBorder
                            border.width: 1

                            Image {
                                id: iconItem
                                anchors.centerIn: parent
                                source: icon
                                width: 22
                                height: 22
                                fillMode: Image.PreserveAspectFit
                                smooth: true
                                opacity: active ? 1 : 0.6
                            }

                            MouseArea {
                                anchors.fill: parent
                                onClicked: root.mode = modeId
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                            }
                        }

                    }
            }

            ComboBox {
                id: yearSelector
                model: [2024, 2025, 2026]
                currentIndex: 1
                onCurrentIndexChanged: root.selectedYear = model[currentIndex]
            }

        }

        Loader {
            id: modeLoader
            Layout.fillWidth: true
            Layout.fillHeight: true

            source: root.mode === 0
                        ? "StatusCards.qml"
                        : (root.mode === 1
                           ? "StatusCalendar.qml"
                           : "StatusGraphs.qml")

            onLoaded: {
                if (!item) return

                if ("appTheme" in item)      item.appTheme = root.appTheme
                if ("habitsModel" in item)   item.habitsModel = root.habitsModel

                if ("selectedYear" in item)  item.selectedYear = root.selectedYear
                if ("habitStore" in item)    item.habitStore = root.store
            }
        }
    }
}

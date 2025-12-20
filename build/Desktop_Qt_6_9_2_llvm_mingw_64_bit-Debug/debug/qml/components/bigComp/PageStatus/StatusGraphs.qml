import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "." as Local

Item {
    id: root
    anchors.fill: parent

    property var appTheme
    property var habitsModel
    property int selectedYear: 2025
    property var habitStore

    property int lineMode: 1

    property var selectedHabitIndices: []
    property var chartLabels: []
    property var chartSeries: []

    readonly property var graphColors: appTheme ? appTheme.graphColors : ["#66BB6A", "#EF5350", "#42A5F5", "#FFA726", "#AB47BC", "#26C6DA", "#8D6E63", "#78909C"]

    onHabitStoreChanged: rebuildChart()
    onSelectedYearChanged: rebuildChart()
    onSelectedHabitIndicesChanged: rebuildChart()
    onLineModeChanged: rebuildChart()

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 16

        RowLayout {
            Layout.fillWidth: true
            spacing: 16

            Button {
                id: selectHabitsBtn
                text: "Обрати звички (" + root.selectedHabitIndices.length + ")"

                background: Rectangle {
                    radius: 12
                    color: appTheme ? appTheme.card : "#FFFFFF"
                    border.color: appTheme ? appTheme.border : "#E0E0E0"
                    border.width: 1
                }

                contentItem: RowLayout {
                    spacing: 8
                    Image {
                        source: "../../../icons/Add Icon.svg"
                        Layout.preferredWidth: 16
                        Layout.preferredHeight: 16
                        fillMode: Image.PreserveAspectFit
                        opacity: 0.6
                    }
                    Text {
                        text: selectHabitsBtn.text
                        font.pixelSize: 14
                        color: appTheme ? appTheme.textMain : "#333"
                        verticalAlignment: Text.AlignVCenter
                    }
                }

                onClicked: habitsPopup.open()
            }

            Item { Layout.fillWidth: true }

            RowLayout {
                spacing: 8
                Text {
                    text: "Вигляд:"
                    color: appTheme ? appTheme.textSecondary : "#888"
                    font.pixelSize: 13
                }

                Rectangle {
                    width: 70; height: 32; radius: 8
                    color: root.lineMode === 0 ? (appTheme ? appTheme.modeActiveBackground : "#E0E0E0") : "transparent"
                    border.color: appTheme ? appTheme.border : "#CCCCCC"
                    border.width: root.lineMode === 0 ? 0 : 1

                    Text {
                        anchors.centerIn: parent
                        text: "Ламана"
                        font.pixelSize: 12
                        color: root.lineMode === 0 && appTheme ? appTheme.primary : (appTheme ? appTheme.textMain : "#333")
                        font.bold: root.lineMode === 0
                    }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.lineMode = 0 }
                }

                Rectangle {
                    width: 70; height: 32; radius: 8
                    color: root.lineMode === 1 ? (appTheme ? appTheme.modeActiveBackground : "#E0E0E0") : "transparent"
                    border.color: appTheme ? appTheme.border : "#CCCCCC"
                    border.width: root.lineMode === 1 ? 0 : 1

                    Text {
                        anchors.centerIn: parent
                        text: "Плавна"
                        font.pixelSize: 12
                        color: root.lineMode === 1 && appTheme ? appTheme.primary : (appTheme ? appTheme.textMain : "#333")
                        font.bold: root.lineMode === 1
                    }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.lineMode = 1 }
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            color: appTheme ? appTheme.card : "#FFFFFF"
            radius: 16
            border.color: appTheme ? appTheme.border : "#E0E0E0"
            border.width: 1

            Text {
                anchors.centerIn: parent
                text: "Оберіть звички для відображення"
                visible: chartSeries.length === 0
                color: appTheme ? appTheme.textPlaceholder : "#999"
                font.pixelSize: 16
            }

            Local.LineChart {
                anchors.fill: parent
                anchors.margins: 24

                series: chartSeries
                xLabels: chartLabels
                smoothLines: root.lineMode === 1

                gridColor: appTheme ? appTheme.border : "#F5F5F5"
                axisColor: appTheme ? appTheme.textSecondary : "#9E9E9E"
            }
        }

        Flow {
            Layout.fillWidth: true
            spacing: 16

            Repeater {
                model: habitStore ? habitStore.habits : []
                delegate: Row {
                    property int hIndex: index
                    property bool isSelected: root.selectedHabitIndices.indexOf(hIndex) !== -1
                    visible: isSelected

                    spacing: 6
                    Rectangle {
                        width: 10; height: 10; radius: 5
                        color: root.graphColors[hIndex % root.graphColors.length]
                        anchors.verticalCenter: parent.verticalCenter
                    }
                    Text {
                        text: modelData.name
                        color: appTheme ? appTheme.textSecondary : "#555"
                        font.pixelSize: 12
                        anchors.verticalCenter: parent.verticalCenter
                    }
                }
            }
        }
    }

    Popup {
        id: habitsPopup
        parent: Overlay.overlay
        x: Math.round((parent.width - width) / 2)
        y: Math.round((parent.height - height) / 2)
        width: 300
        height: Math.min(400, 60 + (habitList.count * 40))
        modal: true
        focus: true
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside

        background: Rectangle {
            radius: 12
            color: appTheme ? appTheme.card : "#FFFFFF"
            border.color: appTheme ? appTheme.border : "#E0E0E0"
            border.width: 1
            layer.enabled: true
        }

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 16
            spacing: 12

            Text {
                text: "Відображати на графіку:"
                font.bold: true
                font.pixelSize: 16
                color: appTheme ? appTheme.textMain : "#333"
            }

            ListView {
                id: habitList
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                model: habitStore ? habitStore.habits : []

                delegate: Item {
                    width: habitList.width
                    height: 36
                    property int hIndex: index
                    property bool isSelected: root.selectedHabitIndices.indexOf(hIndex) !== -1

                    RowLayout {
                        anchors.fill: parent
                        spacing: 12
                        Rectangle {
                            width: 18; height: 18; radius: 4
                            border.color: isSelected ? (appTheme ? appTheme.primary : "#4CD964") : (appTheme ? appTheme.textPlaceholder : "#CCC")
                            color: isSelected ? (appTheme ? appTheme.primary : "#4CD964") : "transparent"
                            Text {
                                anchors.centerIn: parent
                                text: "✓"
                                color: "white"
                                visible: isSelected
                                font.pixelSize: 12
                            }
                        }
                        Rectangle {
                            width: 8; height: 8; radius: 4
                            color: root.graphColors[hIndex % root.graphColors.length]
                        }
                        Text {
                            text: modelData.name
                            Layout.fillWidth: true
                            elide: Text.ElideRight
                            color: appTheme ? appTheme.textMain : "#333"
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            var arr = root.selectedHabitIndices.slice()
                            var pos = arr.indexOf(index)
                            if (pos === -1) {
                                arr.push(index)
                            } else {
                                if (arr.length > 1) arr.splice(pos, 1)
                            }
                            arr.sort(function(a, b){return a-b})
                            root.selectedHabitIndices = arr
                        }
                    }
                }
            }

            Button {
                text: "Закрити"
                Layout.alignment: Qt.AlignRight

                background: Rectangle {
                    radius: 8
                    color: "transparent"
                }
                contentItem: Text {
                    text: parent.text
                    color: appTheme ? appTheme.primary : "blue"
                    font.bold: true
                    horizontalAlignment: Text.AlignRight
                }

                onClicked: habitsPopup.close()
            }
        }
    }

    function rebuildChart() {
        if (!habitStore || !habitStore.habits) return
        var allHabits = habitStore.habits

        var year = selectedYear

        var labels = ["Січ", "Лют", "Бер", "Кві", "Тра", "Чер", "Лип", "Сер", "Вер", "Жов", "Лис", "Гру"]
        var ranges = []

        for (var m = 0; m < 12; m++) {
            var start = new Date(year, m, 1)
            var end = new Date(year, m + 1, 0)
            ranges.push({start: start, end: end})
        }

        root.chartLabels = labels

        var newSeries = []
        var today = new Date()

        for (var i = 0; i < selectedHabitIndices.length; i++) {
            var hIndex = selectedHabitIndices[i]
            if (hIndex < 0 || hIndex >= allHabits.length) continue

            var habit = allHabits[hIndex]
            var vals = []

            for (var r = 0; r < ranges.length; r++) {
                var range = ranges[r]

                if (range.start > today && year >= today.getFullYear()) {
                     continue
                }

                var totalPlanned = 0
                var totalDone = 0

                var iter = new Date(range.start)
                while (iter <= range.end) {
                    var iso = Qt.formatDate(iter, "yyyy-MM-dd")
                    var state = habitStore.dayState(habit.id, iso)

                    if (state === 2 || state === 3) {
                        totalPlanned++
                        if (state === 2) totalDone++
                    }
                    iter.setDate(iter.getDate() + 1)
                }

                if (totalPlanned > 0) {
                    vals.push(Math.round((totalDone / totalPlanned) * 100))
                } else {
                    vals.push(0)
                }
            }

            newSeries.push({
                label: habit.name,
                color: root.graphColors[hIndex % root.graphColors.length], // Используем массив из theme
                values: vals
            })
        }
        root.chartSeries = newSeries
    }

    Component.onCompleted: {
        if (habitStore && habitStore.habits.length > 0 && selectedHabitIndices.length === 0) {
            selectedHabitIndices = [0]
        }
        rebuildChart()
    }
}

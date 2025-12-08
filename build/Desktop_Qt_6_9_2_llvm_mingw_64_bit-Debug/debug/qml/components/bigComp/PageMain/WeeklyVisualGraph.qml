import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import ".."
import "../.."

Card {
    id: root

    property alias appTheme: root.appTheme
    property var model: []
    property int mode: 0

    padding: 24
    cornerRadius: 16

    ColumnLayout {
        anchors.fill: parent
        spacing: 16

        RowLayout {
            Layout.fillWidth: true

            Text {
                text: "Візуальний графік звичок"
                font.pixelSize: 20
                font.bold: true
                color: appTheme.textMain
            }

            Item { Layout.fillWidth: true }

            RowLayout {
                spacing: 8

                Button {
                    id: barsButton
                    text: "Статус-бари"
                    checkable: true
                    checked: root.mode === 0
                    onClicked: root.mode = 0

                    background: Rectangle {
                        radius: 12
                        color: barsButton.checked ? appTheme.primary : "#E0E0E0"
                    }

                    contentItem: Text {
                        text: barsButton.text
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        anchors.fill: parent
                        anchors.margins: 8
                        font.pixelSize: 14
                        color: barsButton.checked ? appTheme.primaryText : appTheme.textMain
                        elide: Text.ElideRight
                    }
                }

                Button {
                    id: graphButton
                    text: "Графік"
                    checkable: true
                    checked: root.mode === 1
                    onClicked: root.mode = 1

                    background: Rectangle {
                        radius: 12
                        color: graphButton.checked ? appTheme.primary : "#E0E0E0"
                    }

                    contentItem: Text {
                        text: graphButton.text
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        anchors.fill: parent
                        anchors.margins: 8
                        font.pixelSize: 14
                        color: graphButton.checked ? appTheme.primaryText : appTheme.textMain
                        elide: Text.ElideRight
                    }
                }
            }
        }

        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true

            Item {
                id: barsView
                anchors.fill: parent
                visible: root.mode === 0

                Row {
                    id: barsRow
                    anchors.fill: parent
                    anchors.margins: 24
                    spacing: 16

                    Repeater {
                        model: root.model

                        Column {
                            spacing: 6
                            anchors.bottom: parent.bottom

                            width: {
                                        var n = root.model.length
                                        if (n <= 0)
                                            return 24

                                        var totalSpacing = barsRow.spacing * (n - 1)
                                        var w = (barsRow.width - totalSpacing) / n
                                        return Math.max(24, w)
                                    }
                            Rectangle {
                                id: bar
                                width: parent.width

                                height: Math.max(40, barsView.height - 80)
                                radius: 4
                                color: "#E0E0E0" // базовый фон столбика

                                property int total: modelData.done + modelData.missed

                                Rectangle {
                                    anchors.fill: parent
                                    visible: bar.total === 0
                                    radius: 4
                                    color: "#D0D0D0"
                                }

                                Item {
                                    anchors.fill: parent
                                    visible: bar.total > 0

                                    Rectangle {
                                        width: parent.width
                                        height: parent.height * (modelData.done / bar.total)
                                        anchors.bottom: parent.bottom
                                        color: "#4CAF50"
                                    }

                                    Rectangle {
                                        width: parent.width
                                        height: parent.height * (modelData.missed / bar.total)
                                        anchors.top: parent.top
                                        color: "#F44336"
                                    }
                                }
                            }

                            Text {
                                width: parent.width
                                horizontalAlignment: Text.AlignHCenter
                                font.pixelSize: 10
                                color: appTheme.textSecondary
                                text: {
                                    if (!modelData.date || modelData.date === "")
                                        return ""
                                    var d = new Date(modelData.date)
                                    return Qt.formatDate(d, "dd.MM")
                                }
                            }
                        }
                    }
                }

                Text {
                    visible: root.model.length === 0
                    anchors.centerIn: parent
                    text: "Графік з'явиться, коли буде хоч одна звичка"
                    font.pixelSize: 16
                    color: appTheme.textSecondary
                }
            }

            //РЕЖИМ 1: ГРАФІК
            Item {
                id: graphView
                anchors.fill: parent
                visible: root.mode === 1

                ColumnLayout {
                    anchors.fill: parent
                    spacing: 8

                    Item {
                        id: chartArea
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.minimumHeight: 120

                        Canvas {
                            id: graphCanvas
                            anchors.fill: parent

                            onPaint: {
                                var ctx = getContext("2d")
                                ctx.clearRect(0, 0, width, height)

                                var data = root.model
                                var n = data.length
                                if (n === 0)
                                    return

                                // поля
                                var left   = 40
                                var right  = width - 10
                                var top    = 10
                                var bottom = height - 20
                                var h      = bottom - top

                                ctx.lineWidth = 1
                                ctx.font = "10px sans-serif"
                                ctx.fillStyle = "#9E9E9E"
                                ctx.textAlign = "right"

                                for (var i = 0; i <= 4; ++i) {
                                    var value = i * 25          // %
                                    var y = bottom - h * (value / 100.0)

                                    ctx.strokeStyle = "#EEEEEE"
                                    ctx.beginPath()
                                    ctx.moveTo(left, y)
                                    ctx.lineTo(right, y)
                                    ctx.stroke()

                                    ctx.fillText(value + "%", left - 6, y + 3)
                                }

                                ctx.strokeStyle = "#DDDDDD"
                                ctx.lineWidth = 1
                                ctx.beginPath()
                                ctx.moveTo(left, bottom)
                                ctx.lineTo(right, bottom)
                                ctx.stroke()

                                var xs = []
                                var ysDone = []
                                var ysMissed = []

                                for (var j = 0; j < n; ++j) {
                                    var d = data[j]
                                    var done   = d.done   || 0
                                    var missed = d.missed || 0
                                    var total  = done + missed

                                    var doneRatio   = total > 0 ? done   / total : 0
                                    var missedRatio = total > 0 ? missed / total : 0

                                    var x = (n === 1)
                                            ? (left + right) / 2
                                            : left + j * (right - left) / (n - 1)

                                    xs.push(x)
                                    ysDone.push(bottom - doneRatio   * h)
                                    ysMissed.push(bottom - missedRatio * h)
                                }

                                ctx.strokeStyle = "#4CAF50"
                                ctx.lineWidth = 2
                                ctx.beginPath()
                                for (var k = 0; k < n; ++k) {
                                    if (k === 0)
                                        ctx.moveTo(xs[k], ysDone[k])
                                    else
                                        ctx.lineTo(xs[k], ysDone[k])
                                }
                                ctx.stroke()

                                ctx.fillStyle = "#4CAF50"
                                for (var k2 = 0; k2 < n; ++k2) {
                                    ctx.beginPath()
                                    ctx.arc(xs[k2], ysDone[k2], 3, 0, Math.PI * 2)
                                    ctx.fill()
                                }

                                ctx.strokeStyle = "#F44336"
                                ctx.lineWidth = 2
                                ctx.beginPath()
                                for (var m = 0; m < n; ++m) {
                                    if (m === 0)
                                        ctx.moveTo(xs[m], ysMissed[m])
                                    else
                                        ctx.lineTo(xs[m], ysMissed[m])
                                }
                                ctx.stroke()

                                ctx.fillStyle = "#F44336"
                                for (var m2 = 0; m2 < n; ++m2) {
                                    ctx.beginPath()
                                    ctx.arc(xs[m2], ysMissed[m2], 3, 0, Math.PI * 2)
                                    ctx.fill()
                                }
                            }

                            onWidthChanged: requestPaint()
                            onHeightChanged: requestPaint()
                        }

                        Text {
                            anchors.centerIn: parent
                            visible: root.model.length === 0
                            text: "Графік з'явиться, коли буде хоч одна звичка"
                            font.pixelSize: 16
                            color: appTheme.textSecondary
                        }

                        Connections {
                            target: root
                            function onModelChanged() {
                                graphCanvas.requestPaint()
                            }
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 16

                        Repeater {
                            model: root.model

                            Text {
                                Layout.fillWidth: true
                                Layout.alignment: Qt.AlignHCenter
                                horizontalAlignment: Text.AlignHCenter
                                font.pixelSize: 10
                                color: appTheme.textSecondary
                                text: {
                                    if (!modelData.date || modelData.date === "")
                                        return ""
                                    var d = new Date(modelData.date)
                                    return Qt.formatDate(d, "dd.MM")
                                }
                            }
                        }
                    }
                }
            }

        }
    }
}

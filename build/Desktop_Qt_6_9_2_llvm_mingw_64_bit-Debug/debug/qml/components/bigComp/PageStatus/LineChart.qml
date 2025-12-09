import QtQuick 2.15

Item {
    id: root
    anchors.fill: parent
    clip: true

    property var series: []
    property var xLabels: []
    property bool smoothLines: false

    property color gridColor: "#eeeeee"
    property color axisColor: "#888888"

    // Свойство прогресса анимации (0.0 -> 1.0)
    property real animProgress: 0.0

    // Анимация отрисовки
    NumberAnimation {
        id: drawAnim
        target: root
        property: "animProgress"
        from: 0.0
        to: 1.0
        duration: 1200             // Время анимации
        easing.type: Easing.OutQuart
    }

    // === ИСПРАВЛЕНИЕ: Все обработчики в одном месте ===

    // При смене данных или режима — перезапускаем анимацию
    onSeriesChanged: drawAnim.restart()
    onSmoothLinesChanged: drawAnim.restart()

    // При смене подписей оси X просто перерисовываем (анимация не обязательна, но можно и restart)
    onXLabelsChanged: canvas.requestPaint()

    // Если вкладка была скрыта и мы на неё перешли — проиграть анимацию
    onVisibleChanged: if(visible) drawAnim.restart()

    // Главный триггер перерисовки — изменение прогресса анимации
    onAnimProgressChanged: canvas.requestPaint()

    Canvas {
        id: canvas
        anchors.fill: parent
        renderStrategy: Canvas.Threaded
        renderTarget: Canvas.Image

        // Функция рисования линий
        function drawLine(ctx, points, color, smooth, limits) {
            if (points.length < 1) return;

            ctx.beginPath();
            ctx.lineWidth = 3;
            ctx.strokeStyle = color;
            ctx.lineJoin = "round";
            ctx.lineCap = "round";

            ctx.moveTo(points[0].x, points[0].y);

            if (!smooth || points.length < 3) {
                // ЛОМАНАЯ
                for (var i = 1; i < points.length; i++) {
                    ctx.lineTo(points[i].x, points[i].y);
                }
            } else {
                // ПЛАВНАЯ (Cubic Bezier)
                for (var i = 0; i < points.length - 1; i++) {
                    var p0 = (i > 0) ? points[i - 1] : points[0];
                    var p1 = points[i];
                    var p2 = points[i + 1];
                    var p3 = (i != points.length - 2) ? points[i + 2] : p2;

                    var cp1x = p1.x + (p2.x - p0.x) / 6;
                    var cp1y = p1.y + (p2.y - p0.y) / 6;
                    var cp2x = p2.x - (p3.x - p1.x) / 6;
                    var cp2y = p2.y - (p3.y - p1.y) / 6;

                    if (limits) {
                        cp1y = Math.max(limits.minY, Math.min(limits.maxY, cp1y));
                        cp2y = Math.max(limits.minY, Math.min(limits.maxY, cp2y));
                    }

                    ctx.bezierCurveTo(cp1x, cp1y, cp2x, cp2y, p2.x, p2.y);
                }
            }
            ctx.stroke();
        }

        onPaint: {
            var ctx = getContext("2d");
            var w = width;
            var h = height;

            ctx.reset();
            ctx.clearRect(0, 0, w, h);

            var paddingLeft = 32;
            var paddingRight = 16;
            var paddingTop = 20;
            var paddingBottom = 30;

            var chartWidth = w - paddingLeft - paddingRight;
            var chartHeight = h - paddingTop - paddingBottom;

            var limits = { minY: paddingTop, maxY: paddingTop + chartHeight };

            if (chartWidth <= 0 || chartHeight <= 0) return;

            // 1. СЕТКА И ОСИ
            ctx.strokeStyle = gridColor;
            ctx.lineWidth = 1;
            ctx.fillStyle = axisColor;
            ctx.font = "10px sans-serif";
            ctx.textAlign = "right";
            ctx.textBaseline = "middle";

            for (var gy = 0; gy <= 4; ++gy) {
                var val = gy * 25;
                var y = paddingTop + chartHeight - (val / 100.0) * chartHeight;
                ctx.beginPath();
                ctx.moveTo(paddingLeft, y);
                ctx.lineTo(paddingLeft + chartWidth, y);
                ctx.stroke();
                ctx.fillText(val + "%", paddingLeft - 6, y);
            }

            var countX = xLabels ? xLabels.length : 0;
            if (countX > 0) {
                ctx.fillStyle = axisColor;
                ctx.textAlign = "center";
                ctx.textBaseline = "top";
                var stepX = countX > 1 ? chartWidth / (countX - 1) : 0;
                var maxLabels = Math.floor(chartWidth / 40);
                var skip = Math.ceil(countX / maxLabels);

                for (var i = 0; i < countX; i++) {
                    if (i % skip !== 0 && i !== countX - 1) continue;
                    var labelX = paddingLeft + (countX > 1 ? i * stepX : chartWidth/2);
                    var labelY = paddingTop + chartHeight + 8;
                    ctx.fillText(xLabels[i], labelX, labelY);
                }
            }

            // 2. ЛИНИИ С МАСКОЙ АНИМАЦИИ
            if (!series || series.length === 0) return;

            ctx.save();
            ctx.beginPath();
            // Маска открывается слева направо
            ctx.rect(0, 0, paddingLeft + (chartWidth * root.animProgress), h);
            ctx.clip();

            for (var s = 0; s < series.length; ++s) {
                var sData = series[s];
                var values = sData.values || [];
                if (values.length === 0) continue;

                var points = [];
                var step = values.length > 1 ? chartWidth / (values.length - 1) : 0;

                for (var j = 0; j < values.length; j++) {
                    var v = Math.max(0, Math.min(100, values[j]));
                    var px = paddingLeft + (values.length > 1 ? j * step : chartWidth/2);
                    var py = paddingTop + chartHeight - (v / 100.0) * chartHeight;
                    points.push({x: px, y: py});
                }

                drawLine(ctx, points, sData.color || "#000", smoothLines, limits);
            }

            ctx.restore();
        }

        onWidthChanged: requestPaint()
        onHeightChanged: requestPaint()
    }
}

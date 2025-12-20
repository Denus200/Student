import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import ".."
import "../.."
import "../../../"
import "../../../styles"

Card {
    id: quoteRoot

    property var appTheme
    property string quoteText: "Завантаження..."

    Layout.fillWidth: true
    Layout.preferredHeight: 380
    cornerRadius: 16
    padding: 24

    function fetchQuote() {
        var xhr = new XMLHttpRequest();
        var url = "https://dummyjson.com/quotes/random";

        xhr.onreadystatechange = function() {
            if (xhr.readyState === XMLHttpRequest.DONE) {
                if (xhr.status === 200) {
                    console.log("Успішний запит до мережі (200 OK)");
                } else {
                    console.log("Помилка мережі: " + xhr.status);
                }
                setRandomLocalQuote();
            }
        }

        xhr.open("GET", url);
        xhr.send();
    }

    function setRandomLocalQuote() {
        var quotes = [
            "Мета це напрямок, звичка шлях. Йдеш не туди, де хочеш бути, а туди, що робиш щодня.",
            "Ми є тим, що ми робимо постійно. Отже, майстерність це не дія, а звичка. (Арістотель)",
            "Посій вчинок пожнеш звичку, посій звичку пожнеш характер, посій характер пожнеш долю.",
            "Мотивація змушує почати. Звичка змушує продовжувати. (Джим Рюн)",
            "Найскладніше у будь якій справі це почати. Далі працює звичка.",
            "Успіх це сума невеликих зусиль, що повторюються день у день."
        ];

        var randomIndex = Math.floor(Math.random() * quotes.length);
        quoteText = quotes[randomIndex];
    }

    Component.onCompleted: {
        fetchQuote()
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            quoteContent.opacity = 0.5
            refreshTimer.start()
        }

        Timer {
            id: refreshTimer
            interval: 200
            onTriggered: {
                quoteContent.opacity = 1
                fetchQuote()
            }
        }
    }

    ColumnLayout {
        id: quoteContent
        anchors.fill: parent
        spacing: 16

        Behavior on opacity { NumberAnimation { duration: 200 } }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 4

            Text {
                text: "Цитата дня"
                font.pixelSize: 20
                font.weight: Font.DemiBold
                color: appTheme.textMain
            }
        }

        Text {
            id: qText
            text: quoteRoot.quoteText
            font.pixelSize: 16
            color: appTheme.textSecondary
            wrapMode: Text.WordWrap
            elide: Text.ElideRight
            Layout.fillWidth: true
            Layout.fillHeight: true
            verticalAlignment: Text.AlignVCenter
        }

        Text {
            text: "(Натисніть, щоб оновити)"
            font.pixelSize: 12
            color: appTheme.textSecondary
            opacity: 0.5
            Layout.alignment: Qt.AlignRight
        }
    }
}

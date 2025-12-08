#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQuickStyle>
#include "HabitStore.h"

int main(int argc, char *argv[])
{
    // Enable high DPI scaling
    QCoreApplication::setAttribute(Qt::AA_EnableHighDpiScaling);

    QGuiApplication app(argc, argv);

    // 🔥 ВОТ ГЛАВНАЯ СТРОКА — включает Material в Qt6
    QQuickStyle::setStyle("Material");

    // Metadata
    app.setOrganizationName("HabitTracker");
    app.setOrganizationDomain("habittracker.local");
    app.setApplicationName("HabitTracker");

    QQmlApplicationEngine engine;

    // === ПОДКЛЮЧАЕМ QML С ДИСКА (а не qrc) ===
    QString qmlPath = QCoreApplication::applicationDirPath() + "/qml/main.qml";
    QUrl mainUrl = QUrl::fromLocalFile(qmlPath);

    // HabitStore
    HabitStore habitStore;
    habitStore.loadFromFile();
    engine.rootContext()->setContextProperty("habitStore", &habitStore);

    QObject::connect(
        &engine, &QQmlApplicationEngine::objectCreated,
        &app, [mainUrl](QObject *obj, const QUrl &objUrl) {
            if (!obj && objUrl == mainUrl)
                QCoreApplication::exit(-1);
        },
        Qt::QueuedConnection
        );

    engine.load(mainUrl);

    return app.exec();
}

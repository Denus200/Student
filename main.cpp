#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQuickStyle>
#include "HabitStore.h"
#include "SettingsStore.h"

int main(int argc, char *argv[])
{
    QCoreApplication::setAttribute(Qt::AA_EnableHighDpiScaling);

    QGuiApplication app(argc, argv);

    QQuickStyle::setStyle("Material");

    app.setOrganizationName("HabitTracker");
    app.setOrganizationDomain("habittracker.local");
    app.setApplicationName("HabitTracker");

    QQmlApplicationEngine engine;

    QString qmlPath = QCoreApplication::applicationDirPath() + "/qml/main.qml";
    QUrl mainUrl = QUrl::fromLocalFile(qmlPath);

    SettingsStore settingsStore;
    engine.rootContext()->setContextProperty("settingsStore", &settingsStore);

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

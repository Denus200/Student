#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "HabitStore.h"

int main(int argc, char *argv[])
{
    // Enable high DPI scaling
    QCoreApplication::setAttribute(Qt::AA_EnableHighDpiScaling);

    // Create application
    QGuiApplication app(argc, argv);

    // Set application metadata
    app.setOrganizationName("HabitTracker");
    app.setOrganizationDomain("habittracker.local");
    app.setApplicationName("HabitTracker");

    // Create QML engine
    QQmlApplicationEngine engine;

    // Create HabitStore instance
    HabitStore habitStore;

    // Load habits from file
    habitStore.loadFromFile();

    // Expose habitStore to QML as context property
    engine.rootContext()->setContextProperty("habitStore", &habitStore);

    // Load main QML file
    const QUrl url(QStringLiteral("qrc:/qml/main.qml"));

    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
                         if (!obj && url == objUrl) {
                             QCoreApplication::exit(-1);
                         }
                     }, Qt::QueuedConnection);

    engine.load(url);

    return app.exec();
}

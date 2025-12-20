#include "SettingsStore.h"

SettingsStore::SettingsStore(QObject *parent)
    : QObject(parent),
    m_themeIndex(0)
{
    QString appDataPath = QStandardPaths::writableLocation(QStandardPaths::AppDataLocation);
    QDir dir;
    if (!dir.exists(appDataPath)) {
        dir.mkpath(appDataPath);
    }
    m_storagePath = appDataPath + "/settings.json";
    qDebug() << "SettingsStore: Path:" << m_storagePath;

    load();
}

void SettingsStore::load()
{
    QFile file(m_storagePath);
    if (!file.open(QIODevice::ReadOnly)) {
        qWarning() << "SettingsStore: No settings file found, using defaults.";
        return;
    }

    QByteArray data = file.readAll();
    file.close();

    QJsonDocument doc = QJsonDocument::fromJson(data);
    if (doc.isNull()) return;

    QJsonObject root = doc.object();

    if (root.contains("themeIndex"))
        m_themeIndex = root["themeIndex"].toInt();
}

void SettingsStore::save()
{
    QJsonObject root;
    root["themeIndex"] = m_themeIndex;

    QJsonDocument doc(root);
    QFile file(m_storagePath);
    if (file.open(QIODevice::WriteOnly)) {
        file.write(doc.toJson());
        file.close();
        qDebug() << "SettingsStore: Saved.";
    } else {
        qWarning() << "SettingsStore: Could not save settings!";
    }
}

int SettingsStore::themeIndex() const { return m_themeIndex; }
void SettingsStore::setThemeIndex(int newThemeIndex)
{
    if (m_themeIndex == newThemeIndex) return;
    m_themeIndex = newThemeIndex;
    save();
    emit themeIndexChanged();
}

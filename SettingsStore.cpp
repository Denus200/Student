#include "SettingsStore.h"

SettingsStore::SettingsStore(QObject *parent) : QObject(parent)
{
    QString appDataPath = QStandardPaths::writableLocation(QStandardPaths::AppDataLocation);
    QDir dir;
    if (!dir.exists(appDataPath)) dir.mkpath(appDataPath);
    m_storagePath = appDataPath + "/settings.json";

    loadSettings();
}

void SettingsStore::setAnimationsEnabled(bool enabled) {
    if (m_animationsEnabled == enabled) return;
    m_animationsEnabled = enabled;
    saveSettings();
    emit settingsChanged();
}

void SettingsStore::setShowWarnings(bool enabled) {
    if (m_showWarnings == enabled) return;
    m_showWarnings = enabled;
    saveSettings();
    emit settingsChanged();
}

void SettingsStore::setThemeIndex(int index) {
    if (m_themeIndex == index) return;
    m_themeIndex = index;
    saveSettings();
    emit settingsChanged();
}

void SettingsStore::loadSettings() {
    QFile file(m_storagePath);
    if (!file.open(QIODevice::ReadOnly)) return; // Используем дефолтные, если файла нет

    QJsonDocument doc = QJsonDocument::fromJson(file.readAll());
    if (!doc.isObject()) return;

    QJsonObject obj = doc.object();
    m_animationsEnabled = obj["animationsEnabled"].toBool(true);
    m_showWarnings = obj["showWarnings"].toBool(true);
    m_themeIndex = obj["themeIndex"].toInt(0);
}

void SettingsStore::saveSettings() {
    QJsonObject obj;
    obj["animationsEnabled"] = m_animationsEnabled;
    obj["showWarnings"] = m_showWarnings;
    obj["themeIndex"] = m_themeIndex;

    QFile file(m_storagePath);
    if (file.open(QIODevice::WriteOnly)) {
        file.write(QJsonDocument(obj).toJson());
        file.close();
    }
}

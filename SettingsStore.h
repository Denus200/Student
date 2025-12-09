#ifndef SETTINGSSTORE_H
#define SETTINGSSTORE_H

#include <QObject>
#include <QJsonObject>
#include <QFile>
#include <QDir>
#include <QStandardPaths>
#include <QDebug>
#include <QJsonDocument>

class SettingsStore : public QObject
{
    Q_OBJECT

    // Свойства, доступные в QML
    Q_PROPERTY(bool animationsEnabled READ animationsEnabled WRITE setAnimationsEnabled NOTIFY settingsChanged)
    Q_PROPERTY(bool showWarnings READ showWarnings WRITE setShowWarnings NOTIFY settingsChanged)
    Q_PROPERTY(int themeIndex READ themeIndex WRITE setThemeIndex NOTIFY settingsChanged)
    // 0 = Red (Default), 1 = Blue, 2 = Dark, etc.

public:
    explicit SettingsStore(QObject *parent = nullptr);

    bool animationsEnabled() const { return m_animationsEnabled; }
    bool showWarnings() const { return m_showWarnings; }
    int themeIndex() const { return m_themeIndex; }

public slots:
    void setAnimationsEnabled(bool enabled);
    void setShowWarnings(bool enabled);
    void setThemeIndex(int index);

signals:
    void settingsChanged();

private:
    void loadSettings();
    void saveSettings();

    QString m_storagePath;

    // Внутренние переменные
    bool m_animationsEnabled = true;
    bool m_showWarnings = true;
    int m_themeIndex = 0;
};

#endif // SETTINGSSTORE_H

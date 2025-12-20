#ifndef SETTINGSSTORE_H
#define SETTINGSSTORE_H

#include <QObject>
#include <QJsonObject>
#include <QFile>
#include <QDir>
#include <QStandardPaths>
#include <QJsonDocument>
#include <QDebug>

class SettingsStore : public QObject
{
    Q_OBJECT

    Q_PROPERTY(int themeIndex READ themeIndex WRITE setThemeIndex NOTIFY themeIndexChanged)

public:
    explicit SettingsStore(QObject *parent = nullptr);

    int themeIndex() const;
    void setThemeIndex(int newThemeIndex);

signals:
    void themeIndexChanged();

private:
    QString m_storagePath;

    int m_themeIndex;

    void load();
    void save();
};

#endif

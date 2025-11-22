#ifndef HABITSTORE_H
#define HABITSTORE_H

#include <QObject>
#include <QString>
#include <QList>
#include <QVariantList>
#include <QVariantMap>

// Simple structure to represent a habit
struct Habit {
    QString id;        // Unique identifier (UUID or incremental)
    QString name;      // Habit name, e.g. "Спорт"
    QString schedule;  // Schedule type, e.g. "daily"
};

// HabitStore manages the list of habits and persists them to JSON
class HabitStore : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QVariantList habits READ habits NOTIFY habitsChanged)

public:
    explicit HabitStore(QObject *parent = nullptr);

    // Property getter - returns habits as QVariantList for QML binding
    QVariantList habits() const;

    // Invokable methods for QML
    Q_INVOKABLE void addHabit(const QString &name, const QString &schedule);
    Q_INVOKABLE void removeHabit(const QString &id);
    Q_INVOKABLE void clearAll();

signals:
    // Emitted when the habits list changes
    void habitsChanged();

public slots:
    // Load habits from JSON file
    void loadFromFile();

    // Save habits to JSON file
    void saveToFile() const;

private:
    // Internal list of habits
    QList<Habit> m_habits;

    // Path to JSON storage file
    QString m_storagePath;

    // Helper to generate unique IDs
    QString generateId() const;
};

#endif // HABITSTORE_H

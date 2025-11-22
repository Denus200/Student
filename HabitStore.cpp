#include "HabitStore.h"
#include <QStandardPaths>
#include <QDir>
#include <QFile>
#include <QJsonDocument>
#include <QJsonArray>
#include <QJsonObject>
#include <QUuid>
#include <QDebug>

HabitStore::HabitStore(QObject *parent)
    : QObject(parent)
{
    // Determine storage path in AppData location
    QString appDataPath = QStandardPaths::writableLocation(QStandardPaths::AppDataLocation);

    // Ensure directory exists
    QDir dir;
    if (!dir.exists(appDataPath)) {
        dir.mkpath(appDataPath);
    }

    // Set full path to habits.json file
    m_storagePath = appDataPath + "/habits.json";

    qDebug() << "HabitStore: Storage path:" << m_storagePath;
}

QVariantList HabitStore::habits() const
{
    // Convert internal list to QVariantList for QML
    QVariantList result;

    for (const Habit &habit : m_habits) {
        QVariantMap habitMap;
        habitMap["id"] = habit.id;
        habitMap["name"] = habit.name;
        habitMap["schedule"] = habit.schedule;
        result.append(habitMap);
    }

    return result;
}

void HabitStore::addHabit(const QString &name, const QString &schedule)
{
    // Create new habit
    Habit newHabit;
    newHabit.id = generateId();
    newHabit.name = name;
    newHabit.schedule = schedule;

    // Add to list
    m_habits.append(newHabit);

    // Persist changes
    saveToFile();

    // Notify QML
    emit habitsChanged();

    qDebug() << "HabitStore: Added habit:" << name;
}

void HabitStore::removeHabit(const QString &id)
{
    // Find and remove habit by ID
    for (int i = 0; i < m_habits.size(); ++i) {
        if (m_habits[i].id == id) {
            m_habits.removeAt(i);

            // Persist changes
            saveToFile();

            // Notify QML
            emit habitsChanged();

            qDebug() << "HabitStore: Removed habit with ID:" << id;
            return;
        }
    }

    qWarning() << "HabitStore: Habit not found with ID:" << id;
}

void HabitStore::clearAll()
{
    // Clear all habits
    m_habits.clear();

    // Persist changes
    saveToFile();

    // Notify QML
    emit habitsChanged();

    qDebug() << "HabitStore: Cleared all habits";
}

void HabitStore::loadFromFile()
{
    QFile file(m_storagePath);

    // If file doesn't exist, start with empty list
    if (!file.exists()) {
        qDebug() << "HabitStore: No existing data file, starting fresh";
        m_habits.clear();
        emit habitsChanged();
        return;
    }

    // Open file for reading
    if (!file.open(QIODevice::ReadOnly)) {
        qWarning() << "HabitStore: Failed to open file for reading:" << m_storagePath;
        return;
    }

    // Read and parse JSON
    QByteArray data = file.readAll();
    file.close();

    QJsonDocument doc = QJsonDocument::fromJson(data);

    if (!doc.isArray()) {
        qWarning() << "HabitStore: Invalid JSON format (expected array)";
        return;
    }

    // Parse habits from JSON array
    QJsonArray habitsArray = doc.array();
    m_habits.clear();

    for (const QJsonValue &value : habitsArray) {
        if (!value.isObject()) {
            continue;
        }

        QJsonObject obj = value.toObject();

        Habit habit;
        habit.id = obj["id"].toString();
        habit.name = obj["name"].toString();
        habit.schedule = obj["schedule"].toString();

        m_habits.append(habit);
    }

    qDebug() << "HabitStore: Loaded" << m_habits.size() << "habits from file";

    // Notify QML
    emit habitsChanged();
}

void HabitStore::saveToFile() const
{
    // Convert habits to JSON array
    QJsonArray habitsArray;

    for (const Habit &habit : m_habits) {
        QJsonObject obj;
        obj["id"] = habit.id;
        obj["name"] = habit.name;
        obj["schedule"] = habit.schedule;

        habitsArray.append(obj);
    }

    // Create JSON document
    QJsonDocument doc(habitsArray);

    // Write to file
    QFile file(m_storagePath);

    if (!file.open(QIODevice::WriteOnly)) {
        qWarning() << "HabitStore: Failed to open file for writing:" << m_storagePath;
        return;
    }

    file.write(doc.toJson());
    file.close();

    qDebug() << "HabitStore: Saved" << m_habits.size() << "habits to file";
}

QString HabitStore::generateId() const
{
    // Generate unique ID using UUID
    return QUuid::createUuid().toString(QUuid::WithoutBraces);
}

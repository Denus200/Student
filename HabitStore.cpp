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
    QString appDataPath = QStandardPaths::writableLocation(QStandardPaths::AppDataLocation);

    QDir dir;
    if (!dir.exists(appDataPath)) {
        dir.mkpath(appDataPath);
    }

    m_storagePath = appDataPath + "/habits.json";

    qDebug() << "HabitStore: Storage path:" << m_storagePath;
}

QVariantList HabitStore::habits() const
{
    QVariantList result;

    for (const Habit &habit : m_habits) {
        QVariantMap habitMap;
        habitMap["id"] = habit.id;
        habitMap["name"] = habit.name;
        habitMap["icon"] = habit.icon;
        habitMap["frequency"] = habit.frequency;
        habitMap["intervalDays"] = habit.intervalDays;
        habitMap["dayOfMonth"] = habit.dayOfMonth;

        QVariantList datesList;
        for (const QDate &d : habit.dates) {
            datesList.append(d.toString(Qt::ISODate));
        }
        habitMap["dates"] = datesList;

        habitMap["repeatWeekly"] = habit.repeatWeekly;

        QVariantList weekdaysList;
        for (int w : habit.weekdays) {
            weekdaysList.append(w);
        }
        habitMap["weekdays"] = weekdaysList;

        habitMap["duration"] = habit.duration;
        habitMap["createdAt"] = habit.createdAt.toString(Qt::ISODate);
        habitMap["status"] = habit.status;

        QVariantMap historyMap;
        for (auto it = habit.history.begin(); it != habit.history.end(); ++it) {
            historyMap[it.key()] = it.value();
        }
        habitMap["history"] = historyMap;

        result.append(habitMap);
    }

    return result;
}

void HabitStore::addHabit(const QString &name,
                          const QString &icon,
                          const QString &frequency,
                          int intervalDays,
                          int dayOfMonth,
                          const QVariantList &dates,
                          bool repeatWeekly,
                          const QVariantList &weekdays,
                          const QString &duration,
                          const QString &status)
{
    Habit newHabit;
    newHabit.id = generateId();
    newHabit.name = name;
    newHabit.icon = icon;
    newHabit.frequency = frequency;
    newHabit.intervalDays = intervalDays;
    newHabit.dayOfMonth = dayOfMonth;
    newHabit.repeatWeekly = repeatWeekly;
    newHabit.duration = duration;
    newHabit.createdAt = QDate::currentDate();
    newHabit.status = status;

    newHabit.history.clear();

    for (const QVariant &v : dates) {
        QDate d = QDate::fromString(v.toString(), Qt::ISODate);
        if (d.isValid()) {
            newHabit.dates.append(d);
        }
    }

    for (const QVariant &v : weekdays) {
        int w = v.toInt();
        if (w >= 1 && w <= 7) {
            newHabit.weekdays.append(w);
        }
    }

    m_habits.append(newHabit);

    saveToFile();
    emit habitsChanged();

    qDebug() << "HabitStore: Added habit:" << name << "frequency:" << frequency;
}

void HabitStore::removeHabit(const QString &id)
{
    for (int i = 0; i < m_habits.size(); ++i) {
        if (m_habits[i].id == id) {
            m_habits.removeAt(i);

            saveToFile();
            emit habitsChanged();

            qDebug() << "HabitStore: Removed habit with ID:" << id;
            return;
        }
    }

    qWarning() << "HabitStore: Habit not found with ID:" << id;
}

void HabitStore::clearAll()
{
    m_habits.clear();
    saveToFile();
    emit habitsChanged();

    qDebug() << "HabitStore: Cleared all habits";
}

void HabitStore::loadFromFile()
{
    QFile file(m_storagePath);

    if (!file.exists()) {
        qDebug() << "HabitStore: No existing data file, starting fresh";
        m_habits.clear();
        emit habitsChanged();
        return;
    }

    if (!file.open(QIODevice::ReadOnly)) {
        qWarning() << "HabitStore: Failed to open file for reading:" << m_storagePath;
        return;
    }

    QByteArray data = file.readAll();
    file.close();

    QJsonDocument doc = QJsonDocument::fromJson(data);

    if (!doc.isArray()) {
        qWarning() << "HabitStore: Invalid JSON format (expected array)";
        return;
    }

    QJsonArray habitsArray = doc.array();
    m_habits.clear();

    for (const QJsonValue &value : habitsArray) {
        if (!value.isObject())
            continue;

        QJsonObject obj = value.toObject();

        Habit habit;
        habit.id = obj["id"].toString();
        habit.name = obj["name"].toString();
        habit.icon = obj["icon"].toString();
        habit.frequency = obj["frequency"].toString();
        habit.intervalDays = obj["intervalDays"].toInt(0);
        habit.dayOfMonth = obj["dayOfMonth"].toInt(0);
        habit.repeatWeekly = obj["repeatWeekly"].toBool(false);
        habit.duration = obj["duration"].toString();
        habit.status = obj["status"].toString("active");

        QString createdStr = obj["createdAt"].toString();
        if (!createdStr.isEmpty()) {
            habit.createdAt = QDate::fromString(createdStr, Qt::ISODate);
        }

        habit.dates.clear();
        QJsonArray datesArray = obj["dates"].toArray();
        for (const QJsonValue &dv : datesArray) {
            QDate d = QDate::fromString(dv.toString(), Qt::ISODate);
            if (d.isValid()) {
                habit.dates.append(d);
            }
        }

        // weekdays
        habit.weekdays.clear();
        QJsonArray weekdaysArray = obj["weekdays"].toArray();
        for (const QJsonValue &wv : weekdaysArray) {
            int w = wv.toInt();
            if (w >= 1 && w <= 7) {
                habit.weekdays.append(w);
            }
        }

        // history
        habit.history.clear();
        QJsonObject histObj = obj["history"].toObject();
        for (const QString &key : histObj.keys()) {
            habit.history[key] = histObj[key].toBool();
        }

        m_habits.append(habit);
    }

    qDebug() << "HabitStore: Loaded" << m_habits.size() << "habits from file";
    emit habitsChanged();
}

void HabitStore::saveToFile() const
{
    QJsonArray habitsArray;

    for (const Habit &habit : m_habits) {
        QJsonObject obj;
        obj["id"] = habit.id;
        obj["name"] = habit.name;
        obj["icon"] = habit.icon;
        obj["frequency"] = habit.frequency;
        obj["intervalDays"] = habit.intervalDays;
        obj["dayOfMonth"] = habit.dayOfMonth;
        obj["repeatWeekly"] = habit.repeatWeekly;
        obj["duration"] = habit.duration;
        obj["createdAt"] = habit.createdAt.toString(Qt::ISODate);
        obj["status"] = habit.status;

        QJsonArray datesArray;
        for (const QDate &d : habit.dates) {
            datesArray.append(d.toString(Qt::ISODate));
        }
        obj["dates"] = datesArray;

        QJsonArray weekdaysArray;
        for (int w : habit.weekdays) {
            weekdaysArray.append(w);
        }
        obj["weekdays"] = weekdaysArray;

        QJsonObject histObj;
        for (auto it = habit.history.constBegin(); it != habit.history.constEnd(); ++it) {
            histObj[it.key()] = it.value();
        }
        obj["history"] = histObj;

        habitsArray.append(obj);
    }

    QJsonDocument doc(habitsArray);

    QFile file(m_storagePath);
    if (!file.open(QIODevice::WriteOnly)) {
        qWarning() << "HabitStore: Failed to open file for writing:" << m_storagePath;
        return;
    }

    file.write(doc.toJson());
    file.close();

    qDebug() << "HabitStore: Saved" << m_habits.size() << "habits to file";
}

void HabitStore::setStatus(const QString &id, const QString &status)
{
    for (Habit &habit : m_habits) {
        if (habit.id == id) {
            habit.status = status;

            saveToFile();
            emit habitsChanged();

            qDebug() << "HabitStore: Status changed for" << id << "->" << status;
            return;
        }
    }

    qWarning() << "HabitStore: setStatus failed, id not found:" << id;
}


QString HabitStore::generateId() const
{
    return QUuid::createUuid().toString(QUuid::WithoutBraces);
}

void HabitStore::setDone(const QString &id, const QString &date, bool done)
{
    for (Habit &habit : m_habits) {
        if (habit.id == id) {
            habit.history[date] = done;
            saveToFile();
            emit habitsChanged();
            qDebug() << "HabitStore: Updated history for" << id << ":" << date << "=" << done;
            return;
        }
    }
}

bool HabitStore::getDone(const QString &id, const QString &date) const
{
    for (const Habit &habit : m_habits) {
        if (habit.id == id) {
            if (habit.history.contains(date)) {
                return habit.history.value(date);
            }
            return false;
        }
    }
    return false;
}

Habit *HabitStore::findHabit(const QString &id)
{
    for (Habit &h : m_habits) {
        if (h.id == id)
            return &h;
    }
    return nullptr;
}

const Habit *HabitStore::findHabitConst(const QString &id) const
{
    for (const Habit &h : m_habits) {
        if (h.id == id)
            return &h;
    }
    return nullptr;
}

bool HabitStore::isPlannedForDate(const Habit &habit, const QDate &date) const
{
    if (!habit.createdAt.isValid())
        return false;

    if (date < habit.createdAt)
        return false;

    if (habit.duration == "year_end") {
        QDate end(habit.createdAt.year(), 12, 31);
        if (date > end)
            return false;
    }

    if (habit.frequency == "daily") {
        int diff = habit.createdAt.daysTo(date);
        if (diff < 0)
            return false;
        int step = habit.intervalDays > 0 ? habit.intervalDays : 1;
        return (diff % step) == 0;
    }

    if (habit.frequency == "weekly") {
        int diff = habit.createdAt.daysTo(date);
        if (diff < 0)
            return false;
        int step = habit.intervalDays > 0 ? habit.intervalDays : 7;
        return (diff % step) == 0;
    }

    if (habit.frequency == "monthly") {
        if (habit.dayOfMonth < 1 || habit.dayOfMonth > 31)
            return false;
        return date.day() == habit.dayOfMonth;
    }

    if (habit.frequency == "custom") {
        if (habit.dates.contains(date))
            return true;

        if (habit.repeatWeekly) {
            int dow = date.dayOfWeek();
            if (habit.weekdays.contains(dow))
                return true;
        }
        return false;
    }

    return false;
}

int HabitStore::dayStateInternal(const Habit &habit, const QDate &date) const
{
    if (!date.isValid())
        return NotRequired;

    QDate today = QDate::currentDate();

    if (date > today)
        return NotArrived;

    if (!isPlannedForDate(habit, date))
        return NotRequired;

    QString iso = date.toString(Qt::ISODate);
    bool done = habit.history.value(iso, false);

    if (done)
        return Done;

    return Missed;
}

int HabitStore::dayState(const QString &id, const QString &dateIso) const
{
    const Habit *habit = findHabitConst(id);
    if (!habit)
        return NotRequired;

    QDate date = QDate::fromString(dateIso, Qt::ISODate);
    if (!date.isValid())
        date = QDate::currentDate();

    return dayStateInternal(*habit, date);
}

QVariantList HabitStore::todayHabits() const
{
    QVariantList list;
    QDate today = QDate::currentDate();
    QString todayIso = today.toString(Qt::ISODate);

    for (const Habit &h : m_habits) {

        if (h.status != "active")
            continue;

        if (!isPlannedForDate(h, today))
            continue;

        QVariantMap m;
        m["id"]   = h.id;
        m["name"] = h.name;
        m["icon"] = h.icon;
        m["done"] = h.history.value(todayIso, false);

        list.append(m);
    }

    return list;
}

QVariantList HabitStore::weeklyOverview(const QString &startDateIso) const
{
    QVariantList result;

    QDate start = QDate::fromString(startDateIso, Qt::ISODate);
    if (!start.isValid())
        return result;

    QList<QDate> days;
    for (int i = 0; i < 7; ++i)
        days.append(start.addDays(i));

    for (const Habit &h : m_habits) {
        if (h.status != "active")
            continue;

        QVariantMap habitObj;
        habitObj["id"]   = h.id;
        habitObj["name"] = h.name;
        habitObj["icon"] = h.icon;

        QVariantList daysList;
        bool hasPlannedThisWeek = false;

        for (const QDate &day : days) {
            int state = dayStateInternal(h, day);

            QVariantMap dayObj;
            dayObj["date"]  = day.toString(Qt::ISODate);
            dayObj["state"] = state;
            daysList.append(dayObj);

            if (state != NotRequired)
                hasPlannedThisWeek = true;
        }

        if (!hasPlannedThisWeek)
            continue;

        habitObj["days"] = daysList;
        result.append(habitObj);
    }

    return result;
}

QVariantList HabitStore::weeklyGraph(const QString &startDateIso) const
{
    QVariantList result;

    QDate start = QDate::fromString(startDateIso, Qt::ISODate);
    if (!start.isValid()) {
        QDate today = QDate::currentDate();
        int dow = today.dayOfWeek();
        start = today.addDays(-(dow - 1));
    }

    QDate today = QDate::currentDate();

    for (int i = 0; i < 7; ++i) {
        QDate d = start.addDays(i);
        QString iso = d.toString(Qt::ISODate);

        int required = 0;
        int doneCount = 0;
        int missed = 0;

        for (const Habit &h : m_habits) {
            if (h.status != "active")
                continue;

            if (!isPlannedForDate(h, d))
                continue;

            required++;

            bool done = h.history.value(iso, false);
            if (done) {
                doneCount++;
            } else if (d <= today) {
                missed++;
            }
        }

        QVariantMap dayMap;
        dayMap["date"] = iso;
        dayMap["required"] = required;
        dayMap["done"] = doneCount;
        dayMap["missed"] = missed;

        result.append(dayMap);
    }

    return result;
}

QDate HabitStore::lastDoneDate(const Habit &habit) const
{
    QDate last;

    for (auto it = habit.history.constBegin(); it != habit.history.constEnd(); ++it) {
        if (!it.value())
            continue;

        QDate d = QDate::fromString(it.key(), Qt::ISODate);
        if (!d.isValid())
            continue;

        if (!last.isValid() || d > last)
            last = d;
    }

    return last;
}

int HabitStore::calcCurrentStreak(const Habit &habit) const
{
    QList<QDate> requiredDays;

    QDate start = habit.createdAt;
    QDate end = QDate::currentDate();

    for (QDate d = start; d <= end; d = d.addDays(1)) {
        if (isPlannedForDate(habit, d))
            requiredDays.append(d);
    }

    int best = 0;
    int current = 0;

    for (const QDate &d : requiredDays) {
        QString iso = d.toString(Qt::ISODate);
        bool done = habit.history.value(iso, false);

        if (done) {
            current++;
            best = std::max(best, current);
        } else {
            current = 0;
        }
    }

    return best;
}

int HabitStore::calcOverdue(const Habit &habit) const
{
    QList<QDate> requiredDays;

    QDate start = habit.createdAt;
    QDate end = QDate::currentDate();

    for (QDate d = start; d <= end; d = d.addDays(1)) {
        if (isPlannedForDate(habit, d))
            requiredDays.append(d);
    }

    int bestMiss = 0;
    int current = 0;

    for (const QDate &d : requiredDays) {
        QString iso = d.toString(Qt::ISODate);
        bool done = habit.history.value(iso, false);

        if (!done) {
            current++;
            bestMiss = std::max(bestMiss, current);
        } else {
            current = 0;
        }
    }

    return bestMiss;
}

QVariantMap HabitStore::bestHabit() const
{
    QList<const Habit*> bestList;
    int best = 0;

    for (const Habit &h : m_habits) {
        if (h.status != "active")
            continue;

        int streak = calcCurrentStreak(h);

        if (streak > best) {
            best = streak;
            bestList.clear();
            bestList.append(&h);
        }
        else if (streak == best && streak > 0) {
            bestList.append(&h);
        }
    }

    QVariantMap result;

    if (best == 0)
        return result;

    int index = QRandomGenerator::global()->bounded(bestList.size());
    const Habit* chosen = bestList[index];

    result["id"] = chosen->id;
    result["name"] = chosen->name;
    result["icon"] = chosen->icon;
    result["streak"] = best;

    return result;
}


QVariantMap HabitStore::worstHabit() const
{
    QVariantMap result;

    const int threshold = 7;
    int worstOverdue = 0;

    QList<const Habit*> worstList;

    for (const Habit &h : m_habits) {
        if (h.status != "active")
            continue;
        int overdue = calcOverdue(h);

        if (overdue < threshold)
            continue;

        if (overdue > worstOverdue) {
            worstOverdue = overdue;
            worstList.clear();
            worstList.append(&h);
        }
        else if (overdue == worstOverdue) {
            worstList.append(&h);
        }
    }

    if (worstList.isEmpty())
        return result;

    int index = QRandomGenerator::global()->bounded(worstList.size());
    const Habit* chosen = worstList[index];

    result["id"] = chosen->id;
    result["name"] = chosen->name;
    result["icon"] = chosen->icon;
    result["overdueDays"] = worstOverdue;

    return result;
}

void HabitStore::updateHabitDetails(const QString &id,
                                    const QString &newName,
                                    const QString &newIcon,
                                    const QString &newStatus,
                                    const QString &frequency,
                                    int intervalDays,
                                    int dayOfMonth,
                                    const QVariantList &dates,
                                    bool repeatWeekly,
                                    const QVariantList &weekdays,
                                    bool clearHistory)
{
    for (Habit &habit : m_habits) {
        if (habit.id == id) {
            habit.name = newName;
            habit.icon = newIcon;
            habit.status = newStatus;

            // Оновлюємо розклад
            habit.frequency = frequency;
            habit.intervalDays = intervalDays;
            habit.dayOfMonth = dayOfMonth;
            habit.repeatWeekly = repeatWeekly;

            // Оновлюємо дати
            habit.dates.clear();
            for (const QVariant &v : dates) {
                QDate d = QDate::fromString(v.toString(), Qt::ISODate);
                if (d.isValid()) habit.dates.append(d);
            }

            // Оновлюємо дні тижня
            habit.weekdays.clear();
            for (const QVariant &v : weekdays) {
                int w = v.toInt();
                if (w >= 1 && w <= 7) habit.weekdays.append(w);
            }

            // Якщо користувач погодився скинути історію (бо змінив розклад)
            if (clearHistory) {
                habit.history.clear();
                qDebug() << "HabitStore: History cleared for" << id;
            }

            saveToFile();
            emit habitsChanged();
            return;
        }
    }
    qWarning() << "HabitStore: updateHabitDetails - habit not found:" << id;
}

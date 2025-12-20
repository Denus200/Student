#ifndef HABITSTORE_H
#define HABITSTORE_H

#include <QObject>
#include <QString>
#include <QList>
#include <QVariantList>
#include <QVariantMap>
#include <QDate>
#include <QMap>
#include <QRandomGenerator>

struct Habit {
    QString id;
    QString name;
    QString icon;
    QString frequency;

    int intervalDays;
    int dayOfMonth;

    QList<QDate> dates;
    bool repeatWeekly;
    QList<int> weekdays;

    QString duration;
    QDate createdAt;

    QString status;
    QMap<QString, bool> history;
};


class HabitStore : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QVariantList habits READ habits NOTIFY habitsChanged)

public:
    explicit HabitStore(QObject *parent = nullptr);

    enum DayState {
        NotArrived = 0,
        NotRequired,
        Done,
        Missed
    };
    Q_ENUM(DayState)

    Q_INVOKABLE void addHabit(const QString &name,
                              const QString &icon,
                              const QString &frequency,
                              int intervalDays,
                              int dayOfMonth,
                              const QVariantList &dates,
                              bool repeatWeekly,
                              const QVariantList &weekdays,
                              const QString &duration,
                              const QString &status);
    Q_INVOKABLE void removeHabit(const QString &id);
    Q_INVOKABLE void clearAll();

    Q_INVOKABLE QVariantList habits() const;

    Q_INVOKABLE QVariantList todayHabits() const;

    Q_INVOKABLE void setDone(const QString &id, const QString &date, bool done);
    Q_INVOKABLE bool getDone(const QString &id, const QString &date) const;

    Q_INVOKABLE int dayState(const QString &id, const QString &dateIso) const;

    Q_INVOKABLE QVariantList weeklyOverview(const QString &startDateIso) const;

    Q_INVOKABLE QVariantList weeklyGraph(const QString &startDateIso) const;

    Q_INVOKABLE QVariantMap bestHabit() const;

    Q_INVOKABLE QVariantMap worstHabit() const;

    Q_INVOKABLE void setStatus(const QString &id, const QString &status);

    Q_INVOKABLE void updateHabitDetails(const QString &id,
                                        const QString &newName,
                                        const QString &newIcon,
                                        const QString &newStatus,
                                        const QString &frequency,
                                        int intervalDays,
                                        int dayOfMonth,
                                        const QVariantList &dates,
                                        bool repeatWeekly,
                                        const QVariantList &weekdays,
                                        bool clearHistory);

signals:
    void habitsChanged();

public slots:
    void loadFromFile();
    void saveToFile() const;

private:
    QList<Habit> m_habits;
    QString m_storagePath;

    QString generateId() const;

    bool isPlannedForDate(const Habit &habit, const QDate &date) const;

    Habit *findHabit(const QString &id);
    const Habit *findHabitConst(const QString &id) const;

    int dayStateInternal(const Habit &habit, const QDate &date) const;

    int calcCurrentStreak(const Habit &habit) const;
    int calcOverdue(const Habit &habit) const;
    QDate lastDoneDate(const Habit &habit) const;
};

#endif

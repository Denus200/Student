/****************************************************************************
** Meta object code from reading C++ file 'HabitStore.h'
**
** Created by: The Qt Meta Object Compiler version 69 (Qt 6.9.2)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../HabitStore.h"
#include <QtCore/qmetatype.h>

#include <QtCore/qtmochelpers.h>

#include <memory>


#include <QtCore/qxptype_traits.h>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'HabitStore.h' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 69
#error "This file was generated using the moc from 6.9.2. It"
#error "cannot be used with the include files from this version of Qt."
#error "(The moc has changed too much.)"
#endif

#ifndef Q_CONSTINIT
#define Q_CONSTINIT
#endif

QT_WARNING_PUSH
QT_WARNING_DISABLE_DEPRECATED
QT_WARNING_DISABLE_GCC("-Wuseless-cast")
namespace {
struct qt_meta_tag_ZN10HabitStoreE_t {};
} // unnamed namespace

template <> constexpr inline auto HabitStore::qt_create_metaobjectdata<qt_meta_tag_ZN10HabitStoreE_t>()
{
    namespace QMC = QtMocConstants;
    QtMocHelpers::StringRefStorage qt_stringData {
        "HabitStore",
        "habitsChanged",
        "",
        "loadFromFile",
        "saveToFile",
        "addHabit",
        "name",
        "icon",
        "frequency",
        "intervalDays",
        "dayOfMonth",
        "QVariantList",
        "dates",
        "repeatWeekly",
        "weekdays",
        "duration",
        "status",
        "removeHabit",
        "id",
        "clearAll",
        "habits",
        "todayHabits",
        "setDone",
        "date",
        "done",
        "getDone",
        "dayState",
        "dateIso",
        "weeklyOverview",
        "startDateIso",
        "weeklyGraph",
        "bestHabit",
        "QVariantMap",
        "worstHabit",
        "setStatus",
        "updateHabitDetails",
        "newName",
        "newIcon",
        "newStatus",
        "clearHistory",
        "DayState",
        "NotArrived",
        "NotRequired",
        "Done",
        "Missed"
    };

    QtMocHelpers::UintData qt_methods {
        // Signal 'habitsChanged'
        QtMocHelpers::SignalData<void()>(1, 2, QMC::AccessPublic, QMetaType::Void),
        // Slot 'loadFromFile'
        QtMocHelpers::SlotData<void()>(3, 2, QMC::AccessPublic, QMetaType::Void),
        // Slot 'saveToFile'
        QtMocHelpers::SlotData<void() const>(4, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'addHabit'
        QtMocHelpers::MethodData<void(const QString &, const QString &, const QString &, int, int, const QVariantList &, bool, const QVariantList &, const QString &, const QString &)>(5, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 6 }, { QMetaType::QString, 7 }, { QMetaType::QString, 8 }, { QMetaType::Int, 9 },
            { QMetaType::Int, 10 }, { 0x80000000 | 11, 12 }, { QMetaType::Bool, 13 }, { 0x80000000 | 11, 14 },
            { QMetaType::QString, 15 }, { QMetaType::QString, 16 },
        }}),
        // Method 'removeHabit'
        QtMocHelpers::MethodData<void(const QString &)>(17, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 18 },
        }}),
        // Method 'clearAll'
        QtMocHelpers::MethodData<void()>(19, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'habits'
        QtMocHelpers::MethodData<QVariantList() const>(20, 2, QMC::AccessPublic, 0x80000000 | 11),
        // Method 'todayHabits'
        QtMocHelpers::MethodData<QVariantList() const>(21, 2, QMC::AccessPublic, 0x80000000 | 11),
        // Method 'setDone'
        QtMocHelpers::MethodData<void(const QString &, const QString &, bool)>(22, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 18 }, { QMetaType::QString, 23 }, { QMetaType::Bool, 24 },
        }}),
        // Method 'getDone'
        QtMocHelpers::MethodData<bool(const QString &, const QString &) const>(25, 2, QMC::AccessPublic, QMetaType::Bool, {{
            { QMetaType::QString, 18 }, { QMetaType::QString, 23 },
        }}),
        // Method 'dayState'
        QtMocHelpers::MethodData<int(const QString &, const QString &) const>(26, 2, QMC::AccessPublic, QMetaType::Int, {{
            { QMetaType::QString, 18 }, { QMetaType::QString, 27 },
        }}),
        // Method 'weeklyOverview'
        QtMocHelpers::MethodData<QVariantList(const QString &) const>(28, 2, QMC::AccessPublic, 0x80000000 | 11, {{
            { QMetaType::QString, 29 },
        }}),
        // Method 'weeklyGraph'
        QtMocHelpers::MethodData<QVariantList(const QString &) const>(30, 2, QMC::AccessPublic, 0x80000000 | 11, {{
            { QMetaType::QString, 29 },
        }}),
        // Method 'bestHabit'
        QtMocHelpers::MethodData<QVariantMap() const>(31, 2, QMC::AccessPublic, 0x80000000 | 32),
        // Method 'worstHabit'
        QtMocHelpers::MethodData<QVariantMap() const>(33, 2, QMC::AccessPublic, 0x80000000 | 32),
        // Method 'setStatus'
        QtMocHelpers::MethodData<void(const QString &, const QString &)>(34, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 18 }, { QMetaType::QString, 16 },
        }}),
        // Method 'updateHabitDetails'
        QtMocHelpers::MethodData<void(const QString &, const QString &, const QString &, const QString &, const QString &, int, int, const QVariantList &, bool, const QVariantList &, bool)>(35, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 18 }, { QMetaType::QString, 36 }, { QMetaType::QString, 37 }, { QMetaType::QString, 38 },
            { QMetaType::QString, 8 }, { QMetaType::Int, 9 }, { QMetaType::Int, 10 }, { 0x80000000 | 11, 12 },
            { QMetaType::Bool, 13 }, { 0x80000000 | 11, 14 }, { QMetaType::Bool, 39 },
        }}),
    };
    QtMocHelpers::UintData qt_properties {
        // property 'habits'
        QtMocHelpers::PropertyData<QVariantList>(20, 0x80000000 | 11, QMC::DefaultPropertyFlags | QMC::EnumOrFlag, 0),
    };
    QtMocHelpers::UintData qt_enums {
        // enum 'DayState'
        QtMocHelpers::EnumData<enum DayState>(40, 40, QMC::EnumFlags{}).add({
            {   41, DayState::NotArrived },
            {   42, DayState::NotRequired },
            {   43, DayState::Done },
            {   44, DayState::Missed },
        }),
    };
    return QtMocHelpers::metaObjectData<HabitStore, qt_meta_tag_ZN10HabitStoreE_t>(QMC::MetaObjectFlag{}, qt_stringData,
            qt_methods, qt_properties, qt_enums);
}
Q_CONSTINIT const QMetaObject HabitStore::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN10HabitStoreE_t>.stringdata,
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN10HabitStoreE_t>.data,
    qt_static_metacall,
    nullptr,
    qt_staticMetaObjectRelocatingContent<qt_meta_tag_ZN10HabitStoreE_t>.metaTypes,
    nullptr
} };

void HabitStore::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    auto *_t = static_cast<HabitStore *>(_o);
    if (_c == QMetaObject::InvokeMetaMethod) {
        switch (_id) {
        case 0: _t->habitsChanged(); break;
        case 1: _t->loadFromFile(); break;
        case 2: _t->saveToFile(); break;
        case 3: _t->addHabit((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[2])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[3])),(*reinterpret_cast< std::add_pointer_t<int>>(_a[4])),(*reinterpret_cast< std::add_pointer_t<int>>(_a[5])),(*reinterpret_cast< std::add_pointer_t<QVariantList>>(_a[6])),(*reinterpret_cast< std::add_pointer_t<bool>>(_a[7])),(*reinterpret_cast< std::add_pointer_t<QVariantList>>(_a[8])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[9])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[10]))); break;
        case 4: _t->removeHabit((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1]))); break;
        case 5: _t->clearAll(); break;
        case 6: { QVariantList _r = _t->habits();
            if (_a[0]) *reinterpret_cast< QVariantList*>(_a[0]) = std::move(_r); }  break;
        case 7: { QVariantList _r = _t->todayHabits();
            if (_a[0]) *reinterpret_cast< QVariantList*>(_a[0]) = std::move(_r); }  break;
        case 8: _t->setDone((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[2])),(*reinterpret_cast< std::add_pointer_t<bool>>(_a[3]))); break;
        case 9: { bool _r = _t->getDone((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[2])));
            if (_a[0]) *reinterpret_cast< bool*>(_a[0]) = std::move(_r); }  break;
        case 10: { int _r = _t->dayState((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[2])));
            if (_a[0]) *reinterpret_cast< int*>(_a[0]) = std::move(_r); }  break;
        case 11: { QVariantList _r = _t->weeklyOverview((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])));
            if (_a[0]) *reinterpret_cast< QVariantList*>(_a[0]) = std::move(_r); }  break;
        case 12: { QVariantList _r = _t->weeklyGraph((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])));
            if (_a[0]) *reinterpret_cast< QVariantList*>(_a[0]) = std::move(_r); }  break;
        case 13: { QVariantMap _r = _t->bestHabit();
            if (_a[0]) *reinterpret_cast< QVariantMap*>(_a[0]) = std::move(_r); }  break;
        case 14: { QVariantMap _r = _t->worstHabit();
            if (_a[0]) *reinterpret_cast< QVariantMap*>(_a[0]) = std::move(_r); }  break;
        case 15: _t->setStatus((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[2]))); break;
        case 16: _t->updateHabitDetails((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[2])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[3])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[4])),(*reinterpret_cast< std::add_pointer_t<QString>>(_a[5])),(*reinterpret_cast< std::add_pointer_t<int>>(_a[6])),(*reinterpret_cast< std::add_pointer_t<int>>(_a[7])),(*reinterpret_cast< std::add_pointer_t<QVariantList>>(_a[8])),(*reinterpret_cast< std::add_pointer_t<bool>>(_a[9])),(*reinterpret_cast< std::add_pointer_t<QVariantList>>(_a[10])),(*reinterpret_cast< std::add_pointer_t<bool>>(_a[11]))); break;
        default: ;
        }
    }
    if (_c == QMetaObject::IndexOfMethod) {
        if (QtMocHelpers::indexOfMethod<void (HabitStore::*)()>(_a, &HabitStore::habitsChanged, 0))
            return;
    }
    if (_c == QMetaObject::ReadProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 0: *reinterpret_cast<QVariantList*>(_v) = _t->habits(); break;
        default: break;
        }
    }
}

const QMetaObject *HabitStore::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *HabitStore::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_staticMetaObjectStaticContent<qt_meta_tag_ZN10HabitStoreE_t>.strings))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int HabitStore::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 17)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 17;
    }
    if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 17)
            *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType();
        _id -= 17;
    }
    if (_c == QMetaObject::ReadProperty || _c == QMetaObject::WriteProperty
            || _c == QMetaObject::ResetProperty || _c == QMetaObject::BindableProperty
            || _c == QMetaObject::RegisterPropertyMetaType) {
        qt_static_metacall(this, _c, _id, _a);
        _id -= 1;
    }
    return _id;
}

// SIGNAL 0
void HabitStore::habitsChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 0, nullptr);
}
QT_WARNING_POP

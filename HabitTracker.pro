QT += core gui quick qml quickcontrols2

CONFIG += c++17

SOURCES += \
    HabitStore.cpp \
    main.cpp

HEADERS += \
    HabitStore.h

FORMS += \
    HabitStore.ui

RESOURCES += \
    qml.qrc \
    qml.qrc

DISTFILES += \
    Theme.qml \
    components/PrimaryButton.qml \
    components/SideNavButton.qml \
    qml/components/PrimaryButton.qml \
    qml/components/SideNavButton.qml \
    qml/main.qml \
    qml/styles/Theme.qml \
    styles/qmldir

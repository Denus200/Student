QT += core gui quick qml quickcontrols2

CONFIG += c++17

win32: RC_ICONS = $$PWD/app_icon.ico

SOURCES += \
    HabitStore.cpp \
    SettingsStore.cpp \
    main.cpp

HEADERS += \
    HabitStore.h \
    SettingsStore.h

FORMS += \
    HabitStore.ui

RESOURCES += \
    resourse.qrc

DISTFILES += \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/Card.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/DatePicker.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/FormComboBox.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/FormTextField.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/HabitCheckRow.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/HabitProgressBar.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/PrimaryButton.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/SecondaryButton.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/SideNavButton.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/bigComp/PageAbout/PageAbout.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/bigComp/PageAllHab/AllHabitsPage.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/bigComp/PageAllHab/EditHabitDialog.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/bigComp/PageAllHab/HabitListItem.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/bigComp/PageAllHab/HabitSection.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/bigComp/PageMain/BestWorstHabitsCard.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/bigComp/PageMain/QuoteBlock.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/bigComp/PageMain/TodayHabitsList.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/bigComp/PageMain/TodayOverviewBlock.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/bigComp/PageMain/WeeklyBlock.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/bigComp/PageMain/WeeklySquare.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/bigComp/PageMain/WeeklyVisualGraph.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/bigComp/PageSettings/PageSettings \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/bigComp/PageSettings/PageSettings.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/bigComp/PageSettings/ThemeSelector.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/bigComp/PageStatus/LineChart.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/bigComp/PageStatus/PageStatus.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/bigComp/PageStatus/StatusCalendar.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/bigComp/PageStatus/StatusCards.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/components/bigComp/PageStatus/StatusGraphs.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/dialogs/AddHabitDialog.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/dialogs/ConfirmDialog.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/icons/Add Icon.svg \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/icons/Alert Icon.svg \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/icons/Calendar Icon.svg \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/icons/Edit Icon.svg \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/icons/Home Icon.svg \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/icons/Settings Icon.svg \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/icons/Stats Icon.svg \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/icons/grid.svg \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/icons/list.svg \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/main.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/styles/Theme.qml \
    build/Desktop_Qt_6_9_2_llvm_mingw_64_bit-Debug/debug/qml/styles/qmldir \
    styles/qmldir

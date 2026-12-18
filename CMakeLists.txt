cmake_minimum_required(VERSION 3.21)
project(ro-assist VERSION 0.2.6 LANGUAGES CXX)

include(GNUInstallDirs)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

enable_testing()

find_package(Qt6 6.7 REQUIRED COMPONENTS Core Gui Widgets Qml Quick QuickControls2 DBus Test)
find_package(Qt6 6.7 QUIET COMPONENTS LinguistTools)
qt_standard_project_setup(REQUIRES 6.7)

# --- Uygulama ---------------------------------------------------------------
qt_add_executable(ro-assist src/main.cpp)
target_include_directories(ro-assist PRIVATE include include/roassist)
target_compile_definitions(ro-assist PRIVATE APP_VERSION="${PROJECT_VERSION}")

set_source_files_properties(qml/Theme.qml qml/TourData.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)

qt_add_qml_module(ro-assist
    URI org.roasd.RoAssist
    VERSION 1.0
    QML_FILES
        qml/Main.qml
        qml/Theme.qml
        qml/TourData.qml
        qml/WelcomePage.qml
        qml/FeaturePage.qml
        qml/DonePage.qml
        qml/ScenePlayer.qml
        qml/ArcProgress.qml
    SOURCES
        include/roassist/tourbackend.h
        src/tourbackend.cpp
)

# Sahne kareleri (docs/tour-scenes.md) ve marka görselleri: qrc:/tour/…, qrc:/brand/…
file(GLOB RO_ASSIST_TOUR_FRAMES RELATIVE ${CMAKE_CURRENT_SOURCE_DIR} CONFIGURE_DEPENDS resources/tour/*.webp)
qt_add_resources(ro-assist "assets"
    PREFIX "/"
    BASE resources
    FILES
        ${RO_ASSIST_TOUR_FRAMES}
        resources/brand/cursor.svg
        resources/brand/ro-asd-mark-light.svg
        resources/brand/ro-asd-mark-dark.svg
        resources/brand/ro-assist.svg
)

target_link_libraries(ro-assist PRIVATE
    Qt6::Core Qt6::Gui Qt6::Widgets Qt6::Qml Qt6::Quick Qt6::QuickControls2 Qt6::DBus)
# qmlcachegen yalnız bayt kodu üretsin: C++'a derlenen QML, Qt'nin sürüme bağlı özel
# API'sine (libQt6Qml.so.6(Qt_6.x_PRIVATE_API)) bağ yaratır; Fedora 44 paket kuralı
# bunu reddeder (docs/fedora44-packaging-note.md). Ro-Store ve ro-Control da böyle.
set_target_properties(ro-assist PROPERTIES QT_QMLCACHEGEN_ARGUMENTS "--only-bytecode")

# ro-Installer ile aynı diller (assets/i18n/locales.json). Kaynak dil İngilizce.
set(RO_ASSIST_LANGUAGES tr en es de fr pt_BR it ru zh_CN ja ar fa)
set(RO_ASSIST_TS_FILES)
foreach(lang IN LISTS RO_ASSIST_LANGUAGES)
    list(APPEND RO_ASSIST_TS_FILES translations/ro-assist_${lang}.ts)
endforeach()
if(TARGET Qt6::lrelease)
    qt_add_translations(ro-assist
        TS_FILES ${RO_ASSIST_TS_FILES}
        RESOURCE_PREFIX /i18n
        LUPDATE_OPTIONS -no-obsolete
    )
endif()

configure_file(packaging/linux/ro-assist.in
        ${CMAKE_CURRENT_BINARY_DIR}/packaging/ro-assist
        @ONLY)

install(TARGETS ro-assist RUNTIME DESTINATION ${CMAKE_INSTALL_LIBEXECDIR}/ro-assist)
install(PROGRAMS ${CMAKE_CURRENT_BINARY_DIR}/packaging/ro-assist
        DESTINATION ${CMAKE_INSTALL_BINDIR})
install(FILES packaging/linux/ro-assist.desktop
        DESTINATION ${CMAKE_INSTALL_DATADIR}/applications)
install(FILES packaging/linux/ro-assist-autostart.desktop
        DESTINATION /etc/xdg/autostart)
install(FILES packaging/linux/io.github.project_ro_asd.ro_assist.metainfo.xml
        DESTINATION ${CMAKE_INSTALL_DATADIR}/metainfo)
install(FILES resources/brand/ro-assist.svg
        DESTINATION ${CMAKE_INSTALL_DATADIR}/icons/hicolor/scalable/apps)

# --- Testler ----------------------------------------------------------------
qt_add_executable(ro-assist-unit-tests
    include/roassist/tourbackend.h
    src/tourbackend.cpp
    tests/tourbackend_test.cpp
)
target_include_directories(ro-assist-unit-tests PRIVATE include)
target_link_libraries(ro-assist-unit-tests PRIVATE Qt6::Test Qt6::Gui Qt6::Qml Qt6::DBus)
add_test(NAME ro-assist-unit-tests COMMAND ro-assist-unit-tests)

# Arayüzü yükler, her sayfayı açar ve her sahne karesinin okunduğunu doğrular.
# Sağdan sola diller (ar, fa) ayrıca denenir.
foreach(lang IN ITEMS tr en ar)
    add_test(NAME ro-assist-smoke-${lang} COMMAND ro-assist --smoke-test --language ${lang})
    set_tests_properties(ro-assist-smoke-${lang} PROPERTIES
        ENVIRONMENT "QT_QPA_PLATFORM=offscreen;QT_QUICK_CONTROLS_STYLE=Basic;QT_FORCE_STDERR_LOGGING=1"
        TIMEOUT 60)
endforeach()

set(CPACK_GENERATOR "RPM")
set(CPACK_PACKAGE_NAME "ro-assist")
set(CPACK_PACKAGE_VERSION "${PROJECT_VERSION}")
set(CPACK_PACKAGE_RELEASE 1)
set(CPACK_PACKAGE_CONTACT "Ebubekir Bulut <ebubekir.bulut99@gmail.com>")
set(CPACK_PACKAGE_VENDOR "Project Ro-ASD")
set(CPACK_PACKAGE_HOMEPAGE_URL "https://github.com/Project-Ro-ASD/ro-Assist")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "Ro-ASD welcome tour")
set(CPACK_PACKAGE_DESCRIPTION_FILE "${CMAKE_CURRENT_SOURCE_DIR}/README.md")
set(CPACK_PACKAGE_DIRECTORY "${CMAKE_BINARY_DIR}/packages")
set(CPACK_PACKAGING_INSTALL_PREFIX "/usr")
set(CPACK_RPM_FILE_NAME "RPM-DEFAULT")
set(CPACK_RPM_PACKAGE_LICENSE "GPL-3.0-or-later")
set(CPACK_RPM_PACKAGE_GROUP "Applications/System")
set(CPACK_RPM_PACKAGE_URL "${CPACK_PACKAGE_HOMEPAGE_URL}")
set(CPACK_RPM_PACKAGE_DESCRIPTION "ro-Assist (Welcome) is the Ro-ASD first-login tour. It introduces the KDE Plasma desktop and the apps that come with the system, using short animated scenes taken from the real apps.")
set(CPACK_RESOURCE_FILE_LICENSE "${CMAKE_CURRENT_SOURCE_DIR}/LICENSE")

include(CPack)

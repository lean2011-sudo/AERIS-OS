cmake_minimum_required(VERSION 3.21)

project(AERISDesktop VERSION 0.1.0 LANGUAGES CXX)

include(GNUInstallDirs)
include(CTest)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick QuickControls2)

qt_standard_project_setup(REQUIRES 6.5)

# Qt 6.8+ needs a qmldir in each QML subdirectory so its implicit imports
# resolve to this module. Keep compatibility with the project's Qt 6.5 minimum.
if(QT_KNOWN_POLICY_QTP0004)
    qt_policy(SET QTP0004 NEW)
endif()

qt_add_executable(aeris-shell
    src/main.cpp
)

qt_add_qml_module(aeris-shell
    URI AerisShell
    VERSION 1.0
    QML_FILES
        qml/Main.qml
        qml/pages/HomePage.qml
        qml/pages/FilesPage.qml
        qml/pages/BrowserPage.qml
        qml/pages/StorePage.qml
        qml/pages/TerminalPage.qml
        qml/pages/AboutPage.qml
)

target_link_libraries(aeris-shell
    PRIVATE
        Qt6::Quick
        Qt6::QuickControls2
)

# KDE window effects are optional. When available, they provide native
# compositor blur on supported KDE sessions; other platforms keep the
# translucent QML fallback without an additional dependency.
if(UNIX AND NOT APPLE)
    find_package(KF6WindowSystem QUIET)
    if(KF6WindowSystem_FOUND)
        target_link_libraries(aeris-shell PRIVATE KF6::WindowSystem)
        target_compile_definitions(aeris-shell PRIVATE AERIS_HAVE_KWINDOWSYSTEM=1)
    endif()
endif()

install(TARGETS aeris-shell
    BUNDLE DESTINATION .
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

if(UNIX AND NOT APPLE)
    install(FILES packaging/aeris-shell.desktop
        DESTINATION ${CMAKE_INSTALL_DATADIR}/applications
    )
endif()

if(BUILD_TESTING)
    find_package(Qt6 6.5 REQUIRED COMPONENTS QuickTest)

    add_executable(aeris-shell-tests
        tests/quicktest.cpp
    )

    target_link_libraries(aeris-shell-tests
        PRIVATE
            Qt6::QuickTest
            Qt6::Qml
            Qt6::Quick
            Qt6::QuickControls2
    )

    target_compile_definitions(aeris-shell-tests PRIVATE
        "QUICK_TEST_SOURCE_DIR=\"${CMAKE_CURRENT_SOURCE_DIR}/tests/qml\""
    )

    add_test(NAME aeris-shell-quicktests
        COMMAND aeris-shell-tests
            -input "${CMAKE_CURRENT_SOURCE_DIR}/tests/qml"
            -platform offscreen
            -v2
            -o "${CMAKE_CURRENT_BINARY_DIR}/aeris-shell-quicktests.txt,txt"
    )
    set_tests_properties(aeris-shell-quicktests PROPERTIES
        ENVIRONMENT "QT_QUICK_BACKEND=software"
    )

    if(UNIX AND NOT APPLE)
        add_test(NAME aeris-shell-startup
            COMMAND bash
                "${CMAKE_CURRENT_SOURCE_DIR}/scripts/check-linux-startup.sh"
                "$<TARGET_FILE:aeris-shell>"
        )
        set_tests_properties(aeris-shell-startup PROPERTIES
            ENVIRONMENT "QT_QPA_PLATFORM=offscreen;QT_QUICK_BACKEND=software"
            TIMEOUT 15
        )
    endif()
endif()

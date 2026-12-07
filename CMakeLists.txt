cmake_minimum_required(VERSION 3.21)

project(AERISDesktop VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick QuickControls2)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(aeris-shell
    src/main.cpp
)

qt_add_qml_module(aeris-shell
    URI AerisShell
    VERSION 1.0
    QML_FILES
        qml/Main.qml
)

target_link_libraries(aeris-shell
    PRIVATE
        Qt6::Quick
        Qt6::QuickControls2
)

install(TARGETS aeris-shell
    BUNDLE DESTINATION .
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

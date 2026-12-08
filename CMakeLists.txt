cmake_minimum_required(VERSION 3.21)
project(ClinicIS LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)

find_package(Qt6 REQUIRED COMPONENTS Core Widgets Sql Network)

add_library(clinicis_core INTERFACE)
target_include_directories(clinicis_core INTERFACE src)
target_link_libraries(clinicis_core INTERFACE Qt6::Core Qt6::Sql Qt6::Network)

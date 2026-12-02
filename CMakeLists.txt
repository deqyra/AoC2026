cmake_minimum_required( VERSION 3.24 )

if( ${CMAKE_VERSION} VERSION_LESS 3.12 )
    cmake_policy( VERSION ${CMAKE_MAJOR_VERSION}.${CMAKE_MINOR_VERSION} )
endif()

project( "Advent of Code 2026" )

set( CMAKE_CXX_STANDARD 23 )
set( CMAKE_BUILD_TYPE "Debug" )

include( FetchContent )

# cpptools
FetchContent_Declare(
    cpptools
    DOWNLOAD_EXTRACT_TIMESTAMP ON
    URL https://github.com/deqyra/CppTools/archive/refs/tags/v1.1.zip
    FIND_PACKAGE_ARGS 1.1
)

set( CPPTOOLS_SKIP_TESTS ON )
FetchContent_MakeAvailable( cpptools )

##
## UPGRADING PROJECT TO FUTURE YEARS:
## ==================================
## 
## - Whole project:                   find "AoC2026" and replace by "AoC20XX"
## - README.md:                       find "2026" and replace by "20XX"
## - scripts/template/main.(cpp|hpp): find "2026" and replace by "20XX"
## - This file, line 16:              reset the two-figure number after AoC2026 to 00
## - This file, lines 40 and down:    erase all
## - remove-item -recurse -force solutions/*, .git, build; git init; git add .; git commit -m "Init"; ./scripts/CreateNewSolution.ps1; mkcd build; llvm; cmake ..; cd ..
## 
## TASKS:
## - Create new solution: new solution folder from template, incremented by 1 from previous solution folder
## - Build latest solution: build the solution that was created last
##

# Problem n°1
add_subdirectory( ${CMAKE_SOURCE_DIR}/solutions/01 ${CMAKE_BINARY_DIR}/01 )


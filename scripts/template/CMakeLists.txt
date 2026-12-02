# Build
add_executable( "AoC2026-XXXX"
    ${CMAKE_CURRENT_SOURCE_DIR}/main.cpp
    ${CMAKE_CURRENT_SOURCE_DIR}/main.hpp
)

target_link_libraries( AoC2026-XXXX PUBLIC ${CMAKE_DL_LIBS} -v
    cpptools::cpptools_static
)

file( GENERATE
    OUTPUT ${CMAKE_BINARY_DIR}/latest_target_file
    CONTENT $<TARGET_FILE:AoC2026-XXXX>
)

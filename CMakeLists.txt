cmake_minimum_required(VERSION 3.27)

set(PROJECT_NAME "CVEC")

include(FetchContent)
include(build-utils/cmake-libs/FetchCMocka.cmake)
include(build-utils/cmake-libs/general_utils.cmake)

set_crosscompile()

project(
        ${PROJECT_NAME}
        VERSION 1.0.0
        DESCRIPTION "Data Structures Implemented as header only macros"
        LANGUAGES C
)

option(ENABLE_CVEC_TESTS "Build and Run Unittests" OFF)
option(ENABLE_CVEC_DOCS "Build Developer Docs" OFF)

if ("${CMAKE_BUILD_TYPE}" STREQUAL "Release" )
    include(CPack)
    set(CPACK_PACKAGE_NAME ${PROJECT_NAME})
    set(CPACK_PACKAGE_VERSION ${CMAKE_PROJECT_VERSION})
endif ()

if (ENABLE_CVEC_DOCS)
    message(STATUS "Docs: ${ENABLE_CVEC_DOCS} building documentation")

    find_package(Doxygen
            REQUIRED dot
            OPTIONAL_COMPONENTS mscgen dia)

    set(DOXYGEN_GENERATE_HTML YES)
    set(DOXYGEN_GENERATE_MAN YES)
    set(DOXYGEN_OUTPUT_DIRECTORY ${PROJECT_SOURCE_DIR}/output/docs/)
    set(DOXYGEN_EXCLUDE_PATTERNS "*/build*")
    doxygen_add_docs(doxygen ${PROJECT_SOURCE_DIR}
            COMMENT "Generating Documentation"
            ALL
    )

    install(DIRECTORY ${DOXYGEN_OUTPUT_DIRECTORY}/html DESTINATION docs/)
    install(DIRECTORY ${DOXYGEN_OUTPUT_DIRECTORY}/man DESTINATION usr/share/)
endif ()

add_subdirectory(src)

if (ENABLE_CVEC_TESTS)
    get_cmocka()
    enable_testing()
    add_subdirectory(tests)
endif ()
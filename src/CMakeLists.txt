add_library(cvec INTERFACE)
target_link_libraries(cvec INTERFACE -static)
target_include_directories(cvec INTERFACE ${CMAKE_CURRENT_SOURCE_DIR})

install(FILES cvec.h cvec-iter.h
        DESTINATION include)
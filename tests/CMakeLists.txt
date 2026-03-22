
add_cross_test(vec_tests vec_unittests.c cmocka-static cvec -static)
#add_executable(vec_tests vec_unittests.c)
#
#target_link_libraries(vec_tests PRIVATE cmocka-static cvec -static)
#
#add_test(NAME vec_tests COMMAND vec_tests)
#install(TARGETS vec_tests
#        CONFIGURATIONS "Debug"
#        RUNTIME DESTINATION ${PROJECT_SOURCE_DIR}/output/debug/tests)
#
#install(TARGETS vec_tests
#        CONFIGURATIONS "Release"
#        RUNTIME DESTINATION ${PROJECT_SOURCE_DIR}/output/release/tests)
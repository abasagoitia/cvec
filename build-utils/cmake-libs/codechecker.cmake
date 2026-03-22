function (run_codechecker)
    set(LOC_COMPILE_COMMANDS ${CMAKE_BINARY_DIR}/compile_commands.json)
    set(LOC_ANALYZE_REPORT ${CMAKE_BINARY_DIR}/cc_reports)
    set(LOC_SKIP_FILE ${CMAKE_SOURCE_DIR}/build_utils/build_configs/SkipFile)
    set(LOC_HTML_OUT ${CMAKE_SOURCE_DIR}/output/Static_Analysis_Reports)

    add_custom_command(
            OUTPUT ${LOC_ANALYZE_REPORT}
            DEPENDS ${LOC_COMPILE_COMMANDS}
            WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
            COMMENT "Analyzing Project using CodeChecker"
            USES_TERMINAL
            COMMAND CodeChecker analyze ${LOC_COMPILE_COMMANDS} -o ${LOC_ANALYZE_REPORT} -i ${LOC_SKIP_FILE} -q || true
    )

    add_custom_command(
            OUTPUT ${LOC_HTML_OUT}
            DEPENDS ${LOC_ANALYZE_REPORT}
            WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
            COMMENT "Parsing CodeChecker Output"
            USES_TERMINAL
            COMMAND CodeChecker parse ${LOC_ANALYZE_REPORT} -e html -o ${LOC_HTML_OUT} || true
            COMMAND rm -rf ${LOC_ANALYZE_REPORT}
    )

    add_custom_target(analyze ALL DEPENDS ${LOC_ANALYZE_REPORT})
    add_custom_target(parse ALL DEPENDS ${LOC_HTML_OUT})
endfunction ()
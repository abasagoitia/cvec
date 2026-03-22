function(fetch_doxygen)
    find_package(Doxygen
            REQUIRED dot
            OPTIONAL_COMPONENTS mscgen dia)

    set(DOXYGEN_GENERATE_HTML YES)
    set(DOXYGEN_GENERATE_MAN YES)
    set(DOXYGEN_OUTPUT_DIRECTORY ${PROJECT_SOURCE_DIR}/output/docs/)
    set(DOXYGEN_EXCLUDE_PATTERNS "*/build/*")
    doxygen_add_docs(doxygen ${PROJECT_SOURCE_DIR}
            COMMENT "Generating Documentation"
            ALL
    )
endfunction()
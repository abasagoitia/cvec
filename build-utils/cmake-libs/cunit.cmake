function (fetch_cunit)
    FetchContent_Declare(cunit
            GIT_REPOSITORY https://gitlab.com/cunity/cunit.git
            GIT_TAG 3.4.1
            SOURCE_SUBDIR CUnit/
    )
    FetchContent_MakeAvailable(cunit)
endfunction ()
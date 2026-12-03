#[=======================================================================[.rst:
FindLibDL
---------

Find the POSIX dynamic loading API.

Imported Targets
^^^^^^^^^^^^^^^^

``LibDL::LibDL``
  The POSIX dynamic loading API, if available.

  Provides the ``LIBDL_SUPPORT`` compile definition to consumers.

Result Variables
^^^^^^^^^^^^^^^^

``LibDL_FOUND``
  Whether the POSIX dynamic loading API is available.

The module requires an enabled C or C++ language.
Version and component discovery are not supported.
#]=======================================================================]

include(CMakePushCheckState)
include(FindPackageHandleStandardArgs)

cmake_push_check_state(RESET)

set(CMAKE_REQUIRED_LIBRARIES "${CMAKE_DL_LIBS}")
set(CMAKE_REQUIRED_QUIET "${LibDL_FIND_QUIETLY}")

if(CMAKE_CXX_COMPILER_LOADED)
    include(CheckCXXSymbolExists)
    check_cxx_symbol_exists(dlopen "dlfcn.h" LibDL_HAVE_DLOPEN)
elseif(CMAKE_C_COMPILER_LOADED)
    include(CheckSymbolExists)
    check_symbol_exists(dlopen "dlfcn.h" LibDL_HAVE_DLOPEN)
else()
    set(LibDL_HAVE_DLOPEN FALSE)
endif()

cmake_pop_check_state()

if(LibDL_HAVE_DLOPEN)
    set(LibDL_AVAILABLE TRUE)
else()
    set(LibDL_AVAILABLE FALSE)
endif()

set(LibDL_VERSION "")

if(LibDL_FIND_VERSION)
    find_package_handle_standard_args(LibDL
        REQUIRED_VARS LibDL_AVAILABLE
        VERSION_VAR LibDL_VERSION
        HANDLE_VERSION_RANGE
        HANDLE_COMPONENTS
    )
else()
    find_package_handle_standard_args(LibDL
        REQUIRED_VARS LibDL_AVAILABLE
        HANDLE_COMPONENTS
    )
endif()

if(LibDL_FOUND AND NOT TARGET LibDL::LibDL)
    add_library(LibDL::LibDL INTERFACE IMPORTED)

    target_compile_definitions(LibDL::LibDL
        INTERFACE
            LIBDL_SUPPORT
    )

    if(CMAKE_DL_LIBS)
        target_link_libraries(LibDL::LibDL
            INTERFACE
                ${CMAKE_DL_LIBS}
        )
    endif()
endif()

#[=======================================================================[.rst:
FindDbgHelp
-----------

Find the Windows Debug Help library.

Imported Targets
^^^^^^^^^^^^^^^^

``DbgHelp::DbgHelp``
  The Windows Debug Help library, if available.

  Provides the ``DBGHELP_SUPPORT`` compile definition to consumers.

Result Variables
^^^^^^^^^^^^^^^^

``DbgHelp_FOUND``
  Whether the Windows Debug Help library is available.

The module requires an enabled C or C++ language.
Version and component discovery are not supported.
#]=======================================================================]

include(CMakePushCheckState)
include(FindPackageHandleStandardArgs)

cmake_push_check_state(RESET)

set(CMAKE_REQUIRED_LIBRARIES dbghelp)
set(CMAKE_REQUIRED_QUIET "${DbgHelp_FIND_QUIETLY}")

if(CMAKE_CXX_COMPILER_LOADED)
    include(CheckCXXSymbolExists)
    check_cxx_symbol_exists(SymCleanup "windows.h;dbghelp.h" DbgHelp_HAVE_SYM_CLEANUP)
elseif(CMAKE_C_COMPILER_LOADED)
    include(CheckSymbolExists)
    check_symbol_exists(SymCleanup "windows.h;dbghelp.h" DbgHelp_HAVE_SYM_CLEANUP)
else()
    set(DbgHelp_HAVE_SYM_CLEANUP FALSE)
endif()

cmake_pop_check_state()

if(DbgHelp_HAVE_SYM_CLEANUP)
    set(DbgHelp_AVAILABLE TRUE)
else()
    set(DbgHelp_AVAILABLE FALSE)
endif()

set(DbgHelp_VERSION "")

if(DbgHelp_FIND_VERSION)
    find_package_handle_standard_args(DbgHelp
        REQUIRED_VARS DbgHelp_AVAILABLE
        VERSION_VAR DbgHelp_VERSION
        HANDLE_VERSION_RANGE
        HANDLE_COMPONENTS
    )
else()
    find_package_handle_standard_args(DbgHelp
        REQUIRED_VARS DbgHelp_AVAILABLE
        HANDLE_COMPONENTS
    )
endif()

if(DbgHelp_FOUND AND NOT TARGET DbgHelp::DbgHelp)
    add_library(DbgHelp::DbgHelp INTERFACE IMPORTED)

    target_compile_definitions(DbgHelp::DbgHelp
        INTERFACE
            DBGHELP_SUPPORT
    )

    target_link_libraries(DbgHelp::DbgHelp
        INTERFACE
            dbghelp
    )
endif()

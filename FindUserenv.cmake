#[=======================================================================[.rst:
FindUserenv
-----------

Find the Windows user environment library.

Imported Targets
^^^^^^^^^^^^^^^^

``Userenv::Userenv``
  The Windows user environment library, if available.

  Provides the ``USERENV_SUPPORT`` compile definition to consumers.

Result Variables
^^^^^^^^^^^^^^^^

``Userenv_FOUND``
  Whether the Windows user environment library is available.

The module requires an enabled C or C++ language.
Version and component discovery are not supported.
#]=======================================================================]

include(CMakePushCheckState)
include(FindPackageHandleStandardArgs)

cmake_push_check_state(RESET)

set(CMAKE_REQUIRED_LIBRARIES userenv)
set(CMAKE_REQUIRED_QUIET "${Userenv_FIND_QUIETLY}")

if(CMAKE_CXX_COMPILER_LOADED)
    include(CheckCXXSymbolExists)
    check_cxx_symbol_exists(CreateEnvironmentBlock "windows.h;userenv.h" Userenv_HAVE_CREATE_ENVIRONMENT_BLOCK)
elseif(CMAKE_C_COMPILER_LOADED)
    include(CheckSymbolExists)
    check_symbol_exists(CreateEnvironmentBlock "windows.h;userenv.h" Userenv_HAVE_CREATE_ENVIRONMENT_BLOCK)
else()
    set(Userenv_HAVE_CREATE_ENVIRONMENT_BLOCK FALSE)
endif()

cmake_pop_check_state()

if(Userenv_HAVE_CREATE_ENVIRONMENT_BLOCK)
    set(Userenv_AVAILABLE TRUE)
else()
    set(Userenv_AVAILABLE FALSE)
endif()

set(Userenv_VERSION "")

if(Userenv_FIND_VERSION)
    find_package_handle_standard_args(Userenv
        REQUIRED_VARS Userenv_AVAILABLE
        VERSION_VAR Userenv_VERSION
        HANDLE_VERSION_RANGE
        HANDLE_COMPONENTS
    )
else()
    find_package_handle_standard_args(Userenv
        REQUIRED_VARS Userenv_AVAILABLE
        HANDLE_COMPONENTS
    )
endif()

if(Userenv_FOUND AND NOT TARGET Userenv::Userenv)
    add_library(Userenv::Userenv INTERFACE IMPORTED)

    target_compile_definitions(Userenv::Userenv
        INTERFACE
            USERENV_SUPPORT
    )

    target_link_libraries(Userenv::Userenv
        INTERFACE
            userenv
    )
endif()

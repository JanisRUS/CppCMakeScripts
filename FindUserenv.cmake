#[=======================================================================[.rst:
FindUserenv
-----------

Find the Windows user environment library.

Imported Targets
^^^^^^^^^^^^^^^^

``Userenv::Userenv``
  The Windows user environment library, if available.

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

set(Userenv_VERSION "")

find_package_handle_standard_args(Userenv
    REQUIRED_VARS Userenv_HAVE_CREATE_ENVIRONMENT_BLOCK
    VERSION_VAR Userenv_VERSION
    HANDLE_VERSION_RANGE
    HANDLE_COMPONENTS
)

if(Userenv_FOUND AND NOT TARGET Userenv::Userenv)
    add_library(Userenv::Userenv INTERFACE IMPORTED)

    target_link_libraries(Userenv::Userenv
        INTERFACE
            userenv
    )
endif()

#[=======================================================================[.rst:
FindBCrypt
----------

Find the Windows Cryptography Next Generation library.

Imported Targets
^^^^^^^^^^^^^^^^

``BCrypt::BCrypt``
  The Windows Cryptography Next Generation library, if available.

Result Variables
^^^^^^^^^^^^^^^^

``BCrypt_FOUND``
  Whether the Windows Cryptography Next Generation library is available.

The module requires an enabled C or C++ language.
Version and component discovery are not supported.
#]=======================================================================]

include(CMakePushCheckState)
include(FindPackageHandleStandardArgs)

cmake_push_check_state(RESET)

set(CMAKE_REQUIRED_LIBRARIES bcrypt)
set(CMAKE_REQUIRED_QUIET "${BCrypt_FIND_QUIETLY}")

if(CMAKE_CXX_COMPILER_LOADED)
    include(CheckCXXSymbolExists)
    check_cxx_symbol_exists(BCryptGenRandom "windows.h;bcrypt.h" BCrypt_HAVE_BCRYPT_GEN_RANDOM)
elseif(CMAKE_C_COMPILER_LOADED)
    include(CheckSymbolExists)
    check_symbol_exists(BCryptGenRandom "windows.h;bcrypt.h" BCrypt_HAVE_BCRYPT_GEN_RANDOM)
else()
    set(BCrypt_HAVE_BCRYPT_GEN_RANDOM FALSE)
endif()

cmake_pop_check_state()

set(BCrypt_VERSION "")

find_package_handle_standard_args(BCrypt
    REQUIRED_VARS BCrypt_HAVE_BCRYPT_GEN_RANDOM
    VERSION_VAR BCrypt_VERSION
    HANDLE_VERSION_RANGE
    HANDLE_COMPONENTS
)

if(BCrypt_FOUND AND NOT TARGET BCrypt::BCrypt)
    add_library(BCrypt::BCrypt INTERFACE IMPORTED)

    target_link_libraries(BCrypt::BCrypt
        INTERFACE
            bcrypt
    )
endif()

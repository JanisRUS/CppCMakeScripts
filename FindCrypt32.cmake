#[=======================================================================[.rst:
FindCrypt32
-----------

Find the Windows Crypt32 library.

Imported Targets
^^^^^^^^^^^^^^^^

``Crypt32::Crypt32``
  The Windows Crypt32 library, if available.

  Provides the ``CRYPT32_SUPPORT`` compile definition to consumers.

Result Variables
^^^^^^^^^^^^^^^^

``Crypt32_FOUND``
  Whether the Windows Crypt32 library is available.

The module requires an enabled C or C++ language.
Version and component discovery are not supported.
#]=======================================================================]

include(CMakePushCheckState)
include(FindPackageHandleStandardArgs)

cmake_push_check_state(RESET)

set(CMAKE_REQUIRED_LIBRARIES crypt32)
set(CMAKE_REQUIRED_QUIET "${Crypt32_FIND_QUIETLY}")

if(CMAKE_CXX_COMPILER_LOADED)
    include(CheckCXXSymbolExists)
    check_cxx_symbol_exists(CertOpenStore "windows.h;wincrypt.h" Crypt32_HAVE_CERT_OPEN_STORE)
elseif(CMAKE_C_COMPILER_LOADED)
    include(CheckSymbolExists)
    check_symbol_exists(CertOpenStore "windows.h;wincrypt.h" Crypt32_HAVE_CERT_OPEN_STORE)
else()
    set(Crypt32_HAVE_CERT_OPEN_STORE FALSE)
endif()

cmake_pop_check_state()

if(Crypt32_HAVE_CERT_OPEN_STORE)
    set(Crypt32_AVAILABLE TRUE)
else()
    set(Crypt32_AVAILABLE FALSE)
endif()

set(Crypt32_VERSION "")

if(Crypt32_FIND_VERSION)
    find_package_handle_standard_args(Crypt32
        REQUIRED_VARS Crypt32_AVAILABLE
        VERSION_VAR Crypt32_VERSION
        HANDLE_VERSION_RANGE
        HANDLE_COMPONENTS
    )
else()
    find_package_handle_standard_args(Crypt32
        REQUIRED_VARS Crypt32_AVAILABLE
        HANDLE_COMPONENTS
    )
endif()

if(Crypt32_FOUND AND NOT TARGET Crypt32::Crypt32)
    add_library(Crypt32::Crypt32 INTERFACE IMPORTED)

    target_compile_definitions(Crypt32::Crypt32
        INTERFACE
            CRYPT32_SUPPORT
    )

    target_link_libraries(Crypt32::Crypt32
        INTERFACE
            crypt32
    )
endif()

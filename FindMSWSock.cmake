#[=======================================================================[.rst:
FindMSWSock
-----------

Find the Microsoft Windows Sockets extensions library.

Imported Targets
^^^^^^^^^^^^^^^^

``MSWSock::MSWSock``
  The Microsoft Windows Sockets extensions library, if available.

  Provides the ``MSWSOCK_SUPPORT`` compile definition to consumers.

Result Variables
^^^^^^^^^^^^^^^^

``MSWSock_FOUND``
  Whether the Microsoft Windows Sockets extensions library is available.

The module requires an enabled C or C++ language.
Version and component discovery are not supported.
#]=======================================================================]

include(CMakePushCheckState)
include(FindPackageHandleStandardArgs)

cmake_push_check_state(RESET)

set(CMAKE_REQUIRED_LIBRARIES mswsock)
set(CMAKE_REQUIRED_QUIET "${MSWSock_FIND_QUIETLY}")

if(CMAKE_CXX_COMPILER_LOADED)
    include(CheckCXXSymbolExists)
    check_cxx_symbol_exists(TransmitFile "winsock2.h;mswsock.h" MSWSock_HAVE_TRANSMIT_FILE)
elseif(CMAKE_C_COMPILER_LOADED)
    include(CheckSymbolExists)
    check_symbol_exists(TransmitFile "winsock2.h;mswsock.h" MSWSock_HAVE_TRANSMIT_FILE)
else()
    set(MSWSock_HAVE_TRANSMIT_FILE FALSE)
endif()

cmake_pop_check_state()

if(MSWSock_HAVE_TRANSMIT_FILE)
    set(MSWSock_AVAILABLE TRUE)
else()
    set(MSWSock_AVAILABLE FALSE)
endif()

set(MSWSock_VERSION "")

if(MSWSock_FIND_VERSION)
    find_package_handle_standard_args(MSWSock
        REQUIRED_VARS MSWSock_AVAILABLE
        VERSION_VAR MSWSock_VERSION
        HANDLE_VERSION_RANGE
        HANDLE_COMPONENTS
    )
else()
    find_package_handle_standard_args(MSWSock
        REQUIRED_VARS MSWSock_AVAILABLE
        HANDLE_COMPONENTS
    )
endif()

if(MSWSock_FOUND AND NOT TARGET MSWSock::MSWSock)
    add_library(MSWSock::MSWSock INTERFACE IMPORTED)

    target_compile_definitions(MSWSock::MSWSock
        INTERFACE
            MSWSOCK_SUPPORT
    )

    target_link_libraries(MSWSock::MSWSock
        INTERFACE
            mswsock
    )
endif()

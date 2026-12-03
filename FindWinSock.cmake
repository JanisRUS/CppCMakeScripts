#[=======================================================================[.rst:
FindWinSock
-----------

Find the Windows Sockets 2 library.

Imported Targets
^^^^^^^^^^^^^^^^

``WinSock::WinSock``
  The Windows Sockets 2 library, if available.

  Provides the ``WINSOCK_SUPPORT`` compile definition to consumers.

Result Variables
^^^^^^^^^^^^^^^^

``WinSock_FOUND``
  Whether the Windows Sockets 2 library is available.

The module requires an enabled C or C++ language.
Version and component discovery are not supported.
#]=======================================================================]

include(CMakePushCheckState)
include(FindPackageHandleStandardArgs)

cmake_push_check_state(RESET)

set(CMAKE_REQUIRED_LIBRARIES ws2_32)
set(CMAKE_REQUIRED_QUIET "${WinSock_FIND_QUIETLY}")

if(CMAKE_CXX_COMPILER_LOADED)
    include(CheckCXXSymbolExists)
    check_cxx_symbol_exists(WSAStartup "winsock2.h" WinSock_HAVE_WSA_STARTUP)
elseif(CMAKE_C_COMPILER_LOADED)
    include(CheckSymbolExists)
    check_symbol_exists(WSAStartup "winsock2.h" WinSock_HAVE_WSA_STARTUP)
else()
    set(WinSock_HAVE_WSA_STARTUP FALSE)
endif()

cmake_pop_check_state()

if(WinSock_HAVE_WSA_STARTUP)
    set(WinSock_AVAILABLE TRUE)
else()
    set(WinSock_AVAILABLE FALSE)
endif()

set(WinSock_VERSION "")

if(WinSock_FIND_VERSION)
    find_package_handle_standard_args(WinSock
        REQUIRED_VARS WinSock_AVAILABLE
        VERSION_VAR WinSock_VERSION
        HANDLE_VERSION_RANGE
        HANDLE_COMPONENTS
    )
else()
    find_package_handle_standard_args(WinSock
        REQUIRED_VARS WinSock_AVAILABLE
        HANDLE_COMPONENTS
    )
endif()

if(WinSock_FOUND AND NOT TARGET WinSock::WinSock)
    add_library(WinSock::WinSock INTERFACE IMPORTED)

    target_compile_definitions(WinSock::WinSock
        INTERFACE
            WINSOCK_SUPPORT
    )

    target_link_libraries(WinSock::WinSock
        INTERFACE
            ws2_32
    )
endif()

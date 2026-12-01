#[=======================================================================[.rst:
FindRPC
-------

Find the Windows RPC runtime library.

Imported Targets
^^^^^^^^^^^^^^^^

``RPC::RPC``
  The Windows RPC runtime library, if available.

Result Variables
^^^^^^^^^^^^^^^^

``RPC_FOUND``
  Whether the Windows RPC runtime library is available.

The module requires an enabled C or C++ language.
Version and component discovery are not supported.
#]=======================================================================]

include(CMakePushCheckState)
include(FindPackageHandleStandardArgs)

cmake_push_check_state(RESET)

set(CMAKE_REQUIRED_LIBRARIES rpcrt4)
set(CMAKE_REQUIRED_QUIET "${RPC_FIND_QUIETLY}")

if(CMAKE_CXX_COMPILER_LOADED)
    include(CheckCXXSymbolExists)
    check_cxx_symbol_exists(UuidCreate "windows.h;rpc.h" RPC_HAVE_UUID_CREATE)
elseif(CMAKE_C_COMPILER_LOADED)
    include(CheckSymbolExists)
    check_symbol_exists(UuidCreate "windows.h;rpc.h" RPC_HAVE_UUID_CREATE)
else()
    set(RPC_HAVE_UUID_CREATE FALSE)
endif()

cmake_pop_check_state()

set(RPC_VERSION "")

find_package_handle_standard_args(RPC
    REQUIRED_VARS RPC_HAVE_UUID_CREATE
    VERSION_VAR RPC_VERSION
    HANDLE_VERSION_RANGE
    HANDLE_COMPONENTS
)

if(RPC_FOUND AND NOT TARGET RPC::RPC)
    add_library(RPC::RPC INTERFACE IMPORTED)

    target_link_libraries(RPC::RPC
        INTERFACE
            rpcrt4
    )
endif()

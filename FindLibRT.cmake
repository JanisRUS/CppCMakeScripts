#[=======================================================================[.rst:
FindLibRT
---------

Find the POSIX realtime library.

If no separate realtime library is found, the module checks
whether representative realtime API symbols are available
without additional link libraries.

Imported Targets
^^^^^^^^^^^^^^^^

``LibRT::LibRT``
  The POSIX realtime library, if available.
  No additional link libraries are required if the checked realtime API
  is provided by the system C library.

  Provides the ``LIBRT_SUPPORT`` compile definition to consumers.

Result Variables
^^^^^^^^^^^^^^^^

``LibRT_FOUND``
  Whether a separate realtime library was found or the fallback API
  checks succeeded.

Cache Variables
^^^^^^^^^^^^^^^

``LibRT_LIBRARY``
  The path to the realtime library, if available.

The module requires an enabled C or C++ language for API checks.
Version and component discovery are not supported.
#]=======================================================================]

include(FindPackageHandleStandardArgs)

find_library(LibRT_LIBRARY
    NAMES rt
)

mark_as_advanced(LibRT_LIBRARY)

set(LibRT_AVAILABLE FALSE)

if(LibRT_LIBRARY)
    set(LibRT_AVAILABLE TRUE)
elseif(CMAKE_CXX_COMPILER_LOADED OR CMAKE_C_COMPILER_LOADED)
    include(CMakePushCheckState)

    cmake_push_check_state(RESET)

    set(CMAKE_REQUIRED_QUIET "${LibRT_FIND_QUIETLY}")

    if(CMAKE_CXX_COMPILER_LOADED)
        include(CheckCXXSymbolExists)

        check_cxx_symbol_exists(clock_gettime "time.h"     LibRT_HAVE_CLOCK_GETTIME)
        check_cxx_symbol_exists(timer_create  "time.h"     LibRT_HAVE_TIMER_CREATE)
        check_cxx_symbol_exists(mq_open       "mqueue.h"   LibRT_HAVE_MQ_OPEN)
        check_cxx_symbol_exists(shm_open      "sys/mman.h" LibRT_HAVE_SHM_OPEN)
        check_cxx_symbol_exists(aio_read      "aio.h"      LibRT_HAVE_AIO_READ)
    else()
        include(CheckSymbolExists)

        check_symbol_exists(clock_gettime "time.h"     LibRT_HAVE_CLOCK_GETTIME)
        check_symbol_exists(timer_create  "time.h"     LibRT_HAVE_TIMER_CREATE)
        check_symbol_exists(mq_open       "mqueue.h"   LibRT_HAVE_MQ_OPEN)
        check_symbol_exists(shm_open      "sys/mman.h" LibRT_HAVE_SHM_OPEN)
        check_symbol_exists(aio_read      "aio.h"      LibRT_HAVE_AIO_READ)
    endif()

    cmake_pop_check_state()

    if(LibRT_HAVE_CLOCK_GETTIME AND
       LibRT_HAVE_TIMER_CREATE  AND
       LibRT_HAVE_MQ_OPEN       AND
       LibRT_HAVE_SHM_OPEN      AND
       LibRT_HAVE_AIO_READ)
        set(LibRT_AVAILABLE TRUE)
    endif()
endif()

set(LibRT_VERSION "")

if(LibRT_FIND_VERSION_COUNT GREATER 0)
    find_package_handle_standard_args(LibRT
        REQUIRED_VARS LibRT_AVAILABLE
        VERSION_VAR LibRT_VERSION
        HANDLE_VERSION_RANGE
        HANDLE_COMPONENTS
    )
else()
    find_package_handle_standard_args(LibRT
        REQUIRED_VARS LibRT_AVAILABLE
        HANDLE_COMPONENTS
    )
endif()

if(LibRT_FOUND AND NOT TARGET LibRT::LibRT)
    add_library(LibRT::LibRT INTERFACE IMPORTED)

    target_compile_definitions(LibRT::LibRT
        INTERFACE
            LIBRT_SUPPORT
    )

    if(LibRT_LIBRARY)
        target_link_libraries(LibRT::LibRT
            INTERFACE
                "${LibRT_LIBRARY}"
        )
    endif()
endif()

#[=======================================================================[.rst:
FindLibUUID
-----------

Find the UUID library using pkg-config.

Imported Targets
^^^^^^^^^^^^^^^^

``LibUUID::LibUUID``
  The UUID library, if available.

  Provides the ``LIBUUID_SUPPORT`` compile definition to consumers.

Result Variables
^^^^^^^^^^^^^^^^

``LibUUID_FOUND``
  Whether the UUID library is available.

``LibUUID_VERSION``
  The version of the UUID library.

Component discovery is not supported.
#]=======================================================================]

include(FindPackageHandleStandardArgs)

find_package(PkgConfig QUIET)

set(LibUUID_VERSION "")

if(PkgConfig_FOUND)
    pkg_check_modules(LibUUID_PC QUIET IMPORTED_TARGET uuid)
    set(LibUUID_VERSION "${LibUUID_PC_VERSION}")
endif()

find_package_handle_standard_args(LibUUID
    REQUIRED_VARS
        PkgConfig_FOUND
        LibUUID_PC_FOUND
    VERSION_VAR LibUUID_VERSION
    HANDLE_VERSION_RANGE
    HANDLE_COMPONENTS
)

if(LibUUID_FOUND AND NOT TARGET LibUUID::LibUUID)
    add_library(LibUUID::LibUUID INTERFACE IMPORTED)

    target_compile_definitions(LibUUID::LibUUID
        INTERFACE
            LIBUUID_SUPPORT
    )

    target_link_libraries(LibUUID::LibUUID
        INTERFACE
            PkgConfig::LibUUID_PC
    )
endif()

# Project-level configuration.
cmake_minimum_required(VERSION 3.13)
project(runner LANGUAGES CXX)

# The name of the executable created for the application. Change this to change
# the on-disk name of your application.
set(BINARY_NAME "mco_advanced")
# The unique GTK application identifier for this application. See:
# https://wiki.gnome.org/HowDoI/ChooseApplicationID
set(APPLICATION_ID "com.monitormx.mcoadvanced")

# Explicitly opt in to modern CMake behaviors to avoid warnings with recent
# versions of CMake.
cmake_policy(SET CMP0063 NEW)

# Load bundled libraries from the lib/ directory relative to the binary.
set(CMAKE_INSTALL_RPATH "$ORIGIN/lib")
set(CMAKE_BUILD_RPATH "$ORIGIN/lib")

# Root filesystem for cross-building.
if(FLUTTER_TARGET_PLATFORM_SYSROOT)
  set(CMAKE_SYSROOT ${FLUTTER_TARGET_PLATFORM_SYSROOT})
  set(CMAKE_FIND_ROOT_PATH ${CMAKE_SYSROOT})
  set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
  set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)
  set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
  set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
endif()

# Define build configuration options.
if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
  set(CMAKE_BUILD_TYPE "Debug" CACHE
    STRING "Flutter build mode" FORCE)
  set_property(CACHE CMAKE_BUILD_TYPE PROPERTY STRINGS
    "Debug" "Profile" "Release")
endif()

# Compilation settings that should be applied to most targets.
#
# Be cautious about adding new options here, as plugins use this function by
# default. In most cases, you should add new options to specific targets instead
# of modifying this function.
function(APPLY_STANDARD_SETTINGS TARGET)
  target_compile_features(${TARGET} PUBLIC cxx_std_14)
  target_compile_options(${TARGET} PRIVATE -Wall -Werror)
  target_compile_options(${TARGET} PRIVATE "$<$<NOT:$<CONFIG:Debug>>:-O3>")
  target_compile_definitions(${TARGET} PRIVATE "$<$<NOT:$<CONFIG:Debug>>:NDEBUG>")
endfunction()

# Flutter library and tool build rules.
set(FLUTTER_MANAGED_DIR "${CMAKE_CURRENT_SOURCE_DIR}/flutter")
add_subdirectory(${FLUTTER_MANAGED_DIR})

# System-level dependencies.
find_package(PkgConfig REQUIRED)
pkg_check_modules(GTK REQUIRED IMPORTED_TARGET gtk+-3.0)

# Application build; see runner/CMakeLists.txt.
add_subdirectory("runner")

# Run the Flutter tool portions of the build. This must not be removed.
add_dependencies(${BINARY_NAME} flutter_assemble)

# Only the install-generated bundle's copy of the executable will launch
# correctly, since the resources must in the right relative locations. To avoid
# people trying to run the unbundled copy, put it in a subdirectory instead of
# the default top-level location.
set_target_properties(${BINARY_NAME}
  PROPERTIES
  RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/intermediates_do_not_run"
  BUILD_RPATH "$ORIGIN/lib"
  INSTALL_RPATH "$ORIGIN/lib"
)


# Generated plugin build rules, which manage building the plugins and adding
# them to the application.
# Release bundles must carry ONNX Runtime with them instead of depending on a
# potentially incompatible system installation.
set(USE_SYSTEM_ONNXRUNTIME OFF CACHE BOOL
  "Bundle ONNX Runtime with the application" FORCE)
include(flutter/generated_plugins.cmake)

# Installed plugins live in lib/, so resolve ONNX next to the plugin. Keep
# its download directory as well while building: the executable's linker
# needs that location to resolve the plugin's libonnxruntime.so.1 dependency.
if(TARGET flutter_onnxruntime_plugin)
  set(_onnx_build_rpath "$ORIGIN")
  foreach(_library IN LISTS PLUGIN_BUNDLED_LIBRARIES)
    if("${_library}" MATCHES "/libonnxruntime\\.so$")
      get_filename_component(_onnx_lib_dir "${_library}" DIRECTORY)
      list(APPEND _onnx_build_rpath "${_onnx_lib_dir}")
    endif()
  endforeach()
  list(REMOVE_DUPLICATES _onnx_build_rpath)
  set_target_properties(flutter_onnxruntime_plugin PROPERTIES
    BUILD_RPATH "${_onnx_build_rpath}"
    INSTALL_RPATH "$ORIGIN")
endif()
# Use the executable's existing $ORIGIN/lib for indirect dependencies too.
target_link_options(${BINARY_NAME} PRIVATE "-Wl,--disable-new-dtags")

# Work around tinycthread/glibc 2.43+ conflict: glibc 2.43 (with Clang 21's
# C23 default) exports once_flag from stdlib.h bt tinycthread in flserial
# defines once_flag as a preprocessor macro, causing a typedef clash.
# __STDC_NO_THREADS__ suppresses the C23 once_flag declaration in glibc stdlib.h.
if(TARGET flserial)
  target_compile_definitions(flserial PRIVATE __STDC_NO_THREADS__)
endif()


# === Installation ===
# By default, "installing" just makes a relocatable bundle in the build
# directory.
set(BUILD_BUNDLE_DIR "${PROJECT_BINARY_DIR}/bundle")
if(CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT)
  set(CMAKE_INSTALL_PREFIX "${BUILD_BUNDLE_DIR}" CACHE PATH "..." FORCE)
endif()

# Start with a clean build bundle directory every time.
install(CODE "
  file(REMOVE_RECURSE \"${BUILD_BUNDLE_DIR}/\")
  " COMPONENT Runtime)

set(INSTALL_BUNDLE_DATA_DIR "${CMAKE_INSTALL_PREFIX}/data")
set(INSTALL_BUNDLE_LIB_DIR "${CMAKE_INSTALL_PREFIX}/lib")

include("${CMAKE_CURRENT_SOURCE_DIR}/../lib_serv/cmake/extension_layer.cmake" OPTIONAL)
if(COMMAND mco_configure_extension)
  mco_configure_extension("${CMAKE_CURRENT_SOURCE_DIR}/.." "${INSTALL_BUNDLE_LIB_DIR}")
endif()

install(TARGETS ${BINARY_NAME} RUNTIME DESTINATION "${CMAKE_INSTALL_PREFIX}"
  COMPONENT Runtime)

install(FILES "${FLUTTER_ICU_DATA_FILE}" DESTINATION "${INSTALL_BUNDLE_DATA_DIR}"
  COMPONENT Runtime)

install(FILES "${FLUTTER_LIBRARY}" DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
  COMPONENT Runtime)

foreach(bundled_library ${PLUGIN_BUNDLED_LIBRARIES})
  if("${bundled_library}" MATCHES "/libonnxruntime\\.so$")
    # Bundle the SONAME, the unversioned name, the versioned library and the
    # shared provider. Install regular files under each name: symlink chains
    # do not survive every Windows/WSL archive workflow.
    get_filename_component(_onnx_lib_dir "${bundled_library}" DIRECTORY)
    file(GLOB _onnx_runtime_libraries
      "${_onnx_lib_dir}/libonnxruntime.so*"
      "${_onnx_lib_dir}/libonnxruntime_providers_shared.so")
    if(NOT _onnx_runtime_libraries)
      message(FATAL_ERROR
        "ONNX Runtime libraries were not found: ${bundled_library}")
    endif()
    foreach(_library IN LISTS _onnx_runtime_libraries)
      get_filename_component(_real_library "${_library}" REALPATH)
      if(NOT EXISTS "${_real_library}")
        message(FATAL_ERROR "ONNX Runtime library was not found: ${_library}")
      endif()
      get_filename_component(_library_name "${_library}" NAME)
      install(FILES "${_real_library}"
        DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
        RENAME "${_library_name}"
        COMPONENT Runtime)
    endforeach()
    # Some archives omit the SONAME link; the plugin still needs this name.
    get_filename_component(_real_onnx_library "${bundled_library}" REALPATH)
    if(NOT EXISTS "${_real_onnx_library}")
      message(FATAL_ERROR
        "ONNX Runtime library was not found: ${bundled_library}")
    endif()
    install(FILES "${_real_onnx_library}"
      DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
      RENAME "libonnxruntime.so.1"
      COMPONENT Runtime)
  else()
    install(FILES "${bundled_library}"
      DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
      COMPONENT Runtime)
  endif()
endforeach(bundled_library)

# Copy the native assets provided by the build.dart from all packages.
set(NATIVE_ASSETS_DIR "${PROJECT_BUILD_DIR}native_assets/linux/")
install(DIRECTORY "${NATIVE_ASSETS_DIR}"
   DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
   COMPONENT Runtime)

# Fully re-copy the assets directory on each build to avoid having stale files
# from a previous install.
set(FLUTTER_ASSET_DIR_NAME "flutter_assets")
install(CODE "
  file(REMOVE_RECURSE \"${INSTALL_BUNDLE_DATA_DIR}/${FLUTTER_ASSET_DIR_NAME}\")
  " COMPONENT Runtime)
install(DIRECTORY "${PROJECT_BUILD_DIR}/${FLUTTER_ASSET_DIR_NAME}"
  DESTINATION "${INSTALL_BUNDLE_DATA_DIR}" COMPONENT Runtime)

# Install the AOT library on non-Debug builds only.
if(NOT CMAKE_BUILD_TYPE MATCHES "Debug")
  install(FILES "${AOT_LIBRARY}" DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
    COMPONENT Runtime)
endif()

# The Flutter bundle is complete before the optional packaging step.
configure_file("${CMAKE_CURRENT_SOURCE_DIR}/appimage.cmake.in"
  "${CMAKE_CURRENT_BINARY_DIR}/appimage.cmake" @ONLY)
install(SCRIPT "${CMAKE_CURRENT_BINARY_DIR}/appimage.cmake" COMPONENT Runtime)

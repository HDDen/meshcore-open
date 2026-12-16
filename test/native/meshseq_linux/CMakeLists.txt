cmake_minimum_required(VERSION 3.13)
project(meshseq_linux_tests LANGUAGES CXX)
find_package(PkgConfig REQUIRED)
pkg_check_modules(AUDIO REQUIRED IMPORTED_TARGET libpulse libpulse-mainloop-glib glib-2.0)
add_executable(meshseq_linux_output_test
  output_test.cc
  ../../../linux/runner/meshseq_audio_output.cc)
target_include_directories(meshseq_linux_output_test PRIVATE ../../../linux/runner)
target_link_libraries(meshseq_linux_output_test PRIVATE PkgConfig::AUDIO)
target_compile_features(meshseq_linux_output_test PRIVATE cxx_std_14)
target_compile_options(meshseq_linux_output_test PRIVATE -Wall -Wextra -Werror)
enable_testing()
add_test(NAME meshseq_linux_output COMMAND bash
  ${CMAKE_CURRENT_SOURCE_DIR}/run_audio_test.sh $<TARGET_FILE:meshseq_linux_output_test>)
set_tests_properties(meshseq_linux_output PROPERTIES TIMEOUT 40)

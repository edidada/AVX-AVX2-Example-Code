cmake_minimum_required(VERSION 3.16)

project(AVX-AVX2-Example-Code
        VERSION 1.0.0
        DESCRIPTION "AVX / AVX2 intrinsics examples"
        LANGUAGES C)

if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE "Release" CACHE STRING "Build type" FORCE)
endif()

set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)
# The examples rely on GNU extensions (for example binary literals like 0b00010111).
set(CMAKE_C_EXTENSIONS ON)

# Keep every example in one flat bin/ directory, matching the Makefile layout.
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin")
foreach(_config IN LISTS CMAKE_CONFIGURATION_TYPES)
    string(TOUPPER "${_config}" _CONFIG)
    set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_${_CONFIG} "${CMAKE_BINARY_DIR}/bin")
endforeach()

if(MSVC)
    message(FATAL_ERROR
        "MSVC is not supported: the examples use GNU C extensions "
        "(binary literals) and <immintrin.h> code paths written for GCC/Clang. "
        "Build with GCC or Clang instead.")
endif()

include(CheckCCompilerFlag)
check_c_compiler_flag("-mavx2" COMPILER_SUPPORTS_MAVX2)
if(NOT COMPILER_SUPPORTS_MAVX2)
    message(FATAL_ERROR
        "${CMAKE_C_COMPILER} does not support -mavx2, which this project requires.")
endif()

add_compile_options(
    -mavx
    -mavx2
    -mfma
    -msse
    -msse2
    -msse3
    -Wall)

list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake")
include(AddExamples)

add_subdirectory(Initialization_Intrinsics)
add_subdirectory(Arithmetic_Intrinsics)
add_subdirectory(Permuting_and_Shuffling)

message(STATUS "Build type:  ${CMAKE_BUILD_TYPE}")
message(STATUS "C compiler:  ${CMAKE_C_COMPILER} (${CMAKE_C_COMPILER_ID} ${CMAKE_C_COMPILER_VERSION})")
message(STATUS "Output dir:  ${CMAKE_RUNTIME_OUTPUT_DIRECTORY}")

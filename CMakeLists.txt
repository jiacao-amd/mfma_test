cmake_minimum_required(VERSION 3.21)
project(mfma_test LANGUAGES CXX HIP)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

set(CMAKE_HIP_ARCHITECTURES gfx942)

add_executable(mfma_test
  src/main.cu
  src/mfma_f32_32x32x2f32.cu
  src/mfma_f32_32x32x8f16.cu
  #src/mfma_323264fp8fp8.cu
)

target_include_directories(mfma_test PRIVATE include)

set_source_files_properties(src/main.cu PROPERTIES LANGUAGE HIP)
set_source_files_properties(src/mfma_f32_32x32x2f32.cu PROPERTIES LANGUAGE HIP)
set_source_files_properties(src/mfma_f32_32x32x8f16.cu PROPERTIES LANGUAGE HIP)
#set_source_files_properties(src/mfma_323264fp8fp8.cu PROPERTIES LANGUAGE HIP)

set_target_properties(mfma_test PROPERTIES LINKER_LANGUAGE HIP)

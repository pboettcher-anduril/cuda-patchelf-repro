cmake_minimum_required(VERSION 3.30)
project(cuda-symbol-test CXX CUDA)
add_compile_options(-Wall)

find_package( CUDAToolkit )

add_library(symbol-lib SHARED src/symbol.cu) # src/empty.cpp)
add_executable(cuda-symbol-test src/main.cpp)
target_link_libraries(symbol-lib CUDA::cudart)

target_link_libraries(cuda-symbol-test symbol-lib)

install(TARGETS cuda-symbol-test DESTINATION bin)
install(TARGETS symbol-lib DESTINATION lib)



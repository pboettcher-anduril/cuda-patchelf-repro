#include <cuda_runtime.h>
#include <stdio.h>

__constant__ int g_int;

int set_up_symbols() {
    int host_int = 42;
    cudaError_t ret = cudaMemcpyToSymbol(g_int, &host_int,
                                sizeof(int), 0, cudaMemcpyHostToDevice);

    if(ret != cudaSuccess) {
        fprintf(stderr, "API error with cudaMemcpyToSymbol: %s\n", cudaGetErrorString(ret));
    }

    return 0;
}

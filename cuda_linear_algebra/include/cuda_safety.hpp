#pragma once

#include <cuda_runtime.h>
#include <iostream>

#define THREADS 256

#define EPSILON 1e-6

#define CUDA_CHECK(call) do { \
    cudaError_t err = (call); \
    if (err != cudaSuccess) \
    { \
        throw std::runtime_error(std::string("CUDA error: ") + cudaGetErrorString(err)); \
    } \
} while (0)

struct  safe_device_t
{
    float           *ptr;

    explicit        safe_device_t(size_t bytes) { CUDA_CHECK(cudaMalloc(&ptr, bytes)); }
                    ~safe_device_t(void) { if (ptr) cudaFree(ptr); }

                    safe_device_t(const safe_device_t&) = delete;
    safe_device_t&  operator=(const safe_device_t&) = delete;
};
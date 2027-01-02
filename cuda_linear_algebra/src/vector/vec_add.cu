#include "vector/vector.hpp"
#include <iostream>
#include <chrono>

__global__ void gpu_vec_add(const float *a, const float *b, float *c, const size_t size)
{
    size_t i = static_cast<size_t>(blockIdx.x) * blockDim.x + threadIdx.x;

    if (i < size)
        c[i] = a[i] + b[i];
}

vec_t   vec_add(const vec_t& a, const vec_t& b)
{
    if (a.size != b.size)
        throw std::runtime_error("vec_add error: different size of vectors");

    if (a.size == 0)
        throw std::runtime_error("vec_add error: vector empty");

    size_t vector_size = a.size;
    size_t bytes = vector_size * sizeof(float);

    safe_device_t dev_a(bytes), dev_b(bytes), dev_c(bytes);

    const auto start_gpu = std::chrono::steady_clock::now();

    CUDA_CHECK(cudaMemcpy(dev_a.ptr, a.data, bytes, cudaMemcpyHostToDevice));
    CUDA_CHECK(cudaMemcpy(dev_b.ptr, b.data, bytes, cudaMemcpyHostToDevice));

    unsigned int blocks = static_cast<unsigned int>((vector_size + THREADS - 1) / THREADS);

    gpu_vec_add<<<blocks, THREADS>>>(dev_a.ptr, dev_b.ptr, dev_c.ptr, vector_size);

    CUDA_CHECK(cudaGetLastError());

    vec_t c = {
        .size = vector_size,
        .data = new float[vector_size],
    };

    CUDA_CHECK(cudaMemcpy(c.data, dev_c.ptr, bytes, cudaMemcpyDeviceToHost));

    const auto end_gpu = std::chrono::steady_clock::now();

    const auto start_cpu = std::chrono::steady_clock::now();

    vec_t vec_cpu = {
        .size = vector_size,
        .data = new float[vector_size],
    };

    for (int i = 0 ; i < vector_size ; i++)
        vec_cpu.data[i] = a.data[i] + b.data[i];

    const auto end_cpu = std::chrono::steady_clock::now();

    std::cout << "GPU = " << std::chrono::duration_cast<std::chrono::microseconds>(end_gpu - start_gpu).count() << std::endl;
    std::cout << "CPU = " << std::chrono::duration_cast<std::chrono::microseconds>(end_cpu - start_cpu).count() << std::endl;

    return c;
}
#include "vector/vector.hpp"
#include <iostream>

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

    return c;
}
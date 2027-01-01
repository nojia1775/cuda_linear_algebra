#include "vector/vector.hpp"
#include <iostream>

__global__ void gpu_vec_add(float *a, float *b, float *c, size_t size)
{
    int i = blockIdx.x * blockDim.x + threadIdx.x;

    if (i < size)
        c[i] = a[i] + b[i];
}

vec_t   vec_add(const vec_t& a, const vec_t& b)
{
    if (a.size != b.size)
        throw std::runtime_error("vec_add error: addition of vectors of different size is impossible");

    size_t vector_size = a.size;
    size_t bytes = vector_size * sizeof(float);

    float *dev_a, *dev_b, *dev_c = nullptr;

    cudaMalloc(&dev_a, bytes);
    cudaMalloc(&dev_b, bytes);
    cudaMalloc(&dev_c, bytes);

    cudaMemcpy(dev_a, a.data, bytes, cudaMemcpyHostToDevice);
    cudaMemcpy(dev_b, b.data, bytes, cudaMemcpyHostToDevice);
    cudaMemset(dev_c, 0, bytes);

    int threads = vector_size;
    int blocks = (vector_size + 255) / 256;

    gpu_vec_add<<<blocks, threads>>>(dev_a, dev_b, dev_c, vector_size);

    cudaDeviceSynchronize();

    vec_t c = {
        .size = vector_size,
        .data = new float[vector_size],
    };

    cudaMemcpy(c.data, dev_c, bytes, cudaMemcpyDeviceToHost);

    cudaFree(dev_a);
    cudaFree(dev_b);
    cudaFree(dev_c);

    return c;
}
#include "vector/vector.hpp"

__global__ void gpu_vec_mul(float *vec, float scalar, const size_t size)
{
    size_t i = static_cast<size_t>(blockIdx.x) * blockDim.x + threadIdx.x;

    if (i < size)
        vec[i] *= scalar;
}

vec_t   vec_mul(const vec_t& vec, float scalar)
{
    size_t vector_size = vec.size;
    size_t bytes = vector_size * sizeof(float);

    if (vector_size == 0)
        throw std::runtime_error("vec_mul error: vector empty");

    vec_t result = {
        .size = vector_size,
        .data = new float[vector_size],
    };

    safe_device_t dev_vec(bytes);

    CUDA_CHECK(cudaMemcpy(dev_vec.ptr, vec.data, bytes, cudaMemcpyHostToDevice));

    unsigned int blocks = static_cast<unsigned int>((vector_size + THREADS - 1) / THREADS);
    
    gpu_vec_mul<<<blocks, THREADS>>>(dev_vec.ptr, scalar, vector_size);

    CUDA_CHECK(cudaGetLastError());

    CUDA_CHECK(cudaMemcpy(result.data, dev_vec.ptr, bytes, cudaMemcpyDeviceToHost));

    return result;
}
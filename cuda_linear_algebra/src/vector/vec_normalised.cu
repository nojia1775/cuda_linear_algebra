#include "vector/vector.hpp"

__global__ void gpu_vec_normalised(float *vec, const float norm, const size_t size)
{
    size_t i = static_cast<size_t>(blockDim.x) * blockIdx.x + threadIdx.x;

    if (i < size)
        vec[i] /= norm;
}

vec_t   vec_normalised(const vec_t& vec)
{
    size_t vector_size = vec.size;
    size_t bytes = vector_size * sizeof(float);

    if (vector_size == 0)
        throw std::runtime_error("vec_normalised error: vector empty");

    float norm = vec_norm(vec);

    safe_device_t dev_vec(bytes);

    CUDA_CHECK(cudaMemcpy(dev_vec.ptr, vec.data, bytes, cudaMemcpyHostToDevice));

    unsigned int blocks = static_cast<unsigned int>((vector_size + THREADS - 1) / THREADS);

    gpu_vec_normalised<<<blocks, THREADS>>>(dev_vec.ptr, norm, vector_size);

    CUDA_CHECK(cudaGetLastError());

    vec_t result = {
        .size = vector_size,
        .data = new float[vector_size],
    };

    CUDA_CHECK(cudaMemcpy(result.data, dev_vec.ptr, bytes, cudaMemcpyDeviceToHost));

    return result;
}
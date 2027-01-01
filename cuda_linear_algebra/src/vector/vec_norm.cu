#include "vector/vector.hpp"
#include <cmath>

__global__ void gpu_vec_norm(const float *vec, float *result, const size_t size)
{
    size_t i = static_cast<size_t>(blockIdx.x) *  blockDim.x + threadIdx.x;

    __shared__ float sum[THREADS];
    float partial = 0.0f;

    if (i < size)
        partial = vec[i] * vec[i];

    sum[threadIdx.x] = partial;

    __syncthreads();

    for (unsigned int s = blockDim.x / 2 ; s > 0 ; s /= 2)
    {
        if (threadIdx.x < s)
            sum[threadIdx.x] += sum[threadIdx.x + s];
        __syncthreads();
    }

    if (threadIdx.x == 0)
        atomicAdd(result, sum[0]);
}

float   vec_norm(const vec_t& vec)
{
    if (vec.size == 0)
        throw std::runtime_error("norm error: vector empty");

    size_t vector_size = vec.size;
    size_t bytes = vector_size * sizeof(float);

    float result;

    safe_device_t dev_vec(bytes), dev_result(sizeof(float));

    CUDA_CHECK(cudaMemcpy(dev_vec.ptr, vec.data, bytes, cudaMemcpyHostToDevice));
    CUDA_CHECK(cudaMemset(dev_result.ptr, 0, sizeof(float)));

    unsigned int blocks = static_cast<unsigned int>((vector_size + THREADS - 1) / THREADS);

    gpu_vec_norm<<<blocks, THREADS>>>(dev_vec.ptr, dev_result.ptr, vector_size);

    CUDA_CHECK(cudaGetLastError());

    CUDA_CHECK(cudaMemcpy(&result, dev_result.ptr, sizeof(float), cudaMemcpyDeviceToHost));

    return std::sqrt(result);
}
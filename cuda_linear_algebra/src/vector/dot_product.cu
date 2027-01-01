#include "vector/vector.hpp"

__global__ void gpu_dot_product(const float *a, const float *b, float *c, const size_t size)
{
    size_t i = static_cast<size_t>(blockIdx.x) * blockDim.x + threadIdx.x;

    __shared__ float sum[THREADS];
    float partial = 0.0f;

    if (i < size)
        partial = a[i] * b[i];

    sum[threadIdx.x] = partial;

    __syncthreads();

    for (unsigned int s = blockDim.x / 2 ; s > 0 ; s /= 2)
    {
        if (threadIdx.x < s)
            sum[threadIdx.x] += sum[threadIdx.x + s];
        __syncthreads();
    }

    if (threadIdx.x == 0)
        atomicAdd(c, sum[0]);
}

float   dot_product(const vec_t& a, const vec_t& b)
{
    if (a.size != b.size)
        throw std::runtime_error("dot_product error: different size of vectors");

    if (a.size == 0)
        throw std::runtime_error("dot_product error: vector empty");

    size_t vector_size = a.size;
    size_t bytes = vector_size * sizeof(float);

    float c;

    safe_device_t dev_a(bytes), dev_b(bytes), dev_c(sizeof(float));

    CUDA_CHECK(cudaMemcpy(dev_a.ptr, a.data, bytes, cudaMemcpyHostToDevice));
    CUDA_CHECK(cudaMemcpy(dev_b.ptr, b.data, bytes, cudaMemcpyHostToDevice));
    CUDA_CHECK(cudaMemset(dev_c.ptr, 0, sizeof(float)));

    unsigned int blocks = static_cast<unsigned int>((vector_size + THREADS - 1) / THREADS);

    gpu_dot_product<<<blocks, THREADS>>>(dev_a.ptr, dev_b.ptr, dev_c.ptr, vector_size);

    CUDA_CHECK(cudaGetLastError());

    CUDA_CHECK(cudaMemcpy(&c, dev_c.ptr, sizeof(float), cudaMemcpyDeviceToHost));

    return c;
}
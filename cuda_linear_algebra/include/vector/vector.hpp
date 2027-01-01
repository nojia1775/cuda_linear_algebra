#pragma once

#include <vector>
#include <cuda_runtime.h>
#include <cuda/cmath>

struct vec_t
{
    size_t  size;
    float   *data;
};

vec_t   init_vec(size_t size, const std::vector<float>& data);
vec_t   init_vec(size_t size, float value);
vec_t   init_vec(size_t size);
void    display_vec(const vec_t& vec);

vec_t   vec_add(const vec_t& a, const vec_t& b);
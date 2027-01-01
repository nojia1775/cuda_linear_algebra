#pragma once

#include <vector>
#include <cuda_runtime.h>
#include <cuda/cmath>
#include "../cuda_safety.hpp"

struct vec_t
{
    size_t  size;
    float   *data;
};

vec_t   init_vec(const std::vector<float>& data);
vec_t   init_vec(size_t size, float value);
vec_t   init_vec(size_t size);
void    display_vec(const vec_t& vec);

vec_t   vec_add(const vec_t& a, const vec_t& b);
vec_t   vec_mul(const vec_t& vec, float scalar);
vec_t   vec_sub(const vec_t& a, const vec_t& b);
float   dot_product(const vec_t& a, const vec_t& b);
vec_t   cross_product(const vec_t& a, const vec_t& b);
float   vec_norm(const vec_t& vec);
vec_t   vec_normalised(const vec_t& vec);
bool    vec_approx_equal(const vec_t& a, const vec_t& b);
bool    linear(const vec_t& a, const vec_t& b);
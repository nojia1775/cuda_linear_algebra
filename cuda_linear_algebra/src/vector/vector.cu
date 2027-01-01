#include "vector/vector.hpp"
#include <iostream>
#include <stdlib.h>
#include <ctime>

vec_t   init_vec(const std::vector<float>& data)
{
    if (data.empty())
        throw std::runtime_error("init_vec error: data empty");

    vec_t vec = {
        .size = data.size(),
        .data = new float[data.size()],
    };

    for (int i = 0 ; i < data.size() ; i++)
        vec.data[i] = data[i];

    return vec;
}

vec_t   init_vec(size_t size, float value)
{
    if (size == 0)
        throw std::runtime_error("init_vec error: size must be greater than 0");

    vec_t vec = {
        .size = size,
        .data = new float[size],
    };

    for (int i = 0 ; i < size ; i++)
        vec.data[i] = value;

    return vec;
}

vec_t   init_vec(size_t size)
{
    if (size == 0)
        throw std::runtime_error("init_vec error: size must be greater than 0");

    std::srand(std::time(nullptr));

     vec_t vec = {
        .size = size,
        .data = new float[size],
    };

    for (int i = 0 ; i < size ; i++)
        vec.data[i] = static_cast<float>(std::rand()) / static_cast<float>(RAND_MAX);

    return vec;
}

void    display_vec(const vec_t& vec)
{
    for (int i = 0 ; i < vec.size ; i++)
    {
        if (i == 0)
            printf("[\n");
        printf("\t%f\n", vec.data[i]);
        if (i == vec.size - 1)
            printf("]\n");
    }
}

bool    vec_approx_equal(const vec_t& a, const vec_t& b)
{
    if (a.size != b.size)
        return false;

    for (int i = 0 ; i < a.size ; i++)
        if (std::abs(a.data[i] - b.data[i]) > EPSILON)
            return false;

    return true;
}

bool    linear(const vec_t& a, const vec_t& b)
{
    if (a.size != b.size)
        return false;
    
    float scalar = a.data[0] / b.data[0];

    for (int i = 1 ; i < a.size ; i++)
        if ((b.data[i] == 0 && a.data[i] != 0) || std::abs(a.data[i] / b.data[i] - scalar) > EPSILON)
            return false;

    return true;
}
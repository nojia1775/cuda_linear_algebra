#include "vector/vector.hpp"
#include <iostream>
#include <stdlib.h>
#include <ctime>

vec_t   init_vec(size_t size, const std::vector<float>& data)
{
    if (data.size() != size)
        throw std::runtime_error("init_vec error: data and size must be equal");

    vec_t vec = {
        .size = size,
        .data = new float[size],
    };

    for (int i = 0 ; i < size ; i++)
        vec.data[i] = data[i];

    return vec;
}

vec_t   init_vec(size_t size, float value)
{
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
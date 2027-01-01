#include "vector/vector.hpp"

vec_t   cross_product(const vec_t& a, const vec_t& b)
{
    if (a.size != 3 || b.size != 3)
        throw std::runtime_error("cross_product error: cross product can only be performed with 3D vectors");

    vec_t c = {
        .size = a.size,
        .data = new float[3],
    };

    c.data[0] = a.data[1] * b.data[2] - a.data[2] * b.data[1];
    c.data[1] = a.data[2] * b.data[0] - a.data[0] * b.data[2];
    c.data[2] = a.data[0] * b.data[1] - a.data[1] * b.data[0];

    return c;
}
#pragma once

#include <vector>

struct  mat_t
{
    size_t  row;
    size_t  col;
    float   *data;
};

mat_t   init_mat(size_t row, size_t col, const std::vector<float>& data);
void    display_mat(const mat_t& mat);
size_t  size_mat(const mat_t& mat) { return mat.col * mat.row; }
// mat_t   mat_add(const mat_t& a, const mat_t& b);
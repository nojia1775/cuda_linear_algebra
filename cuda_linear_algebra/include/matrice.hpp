#pragma once

#include <stdlib.h>
#include <vector>

struct  mat_t
{
    size_t  row;
    size_t  col;
    float   *data;
};

mat_t   init_matrice(int row, int col, std::vector<float> data);
void    display_mat(const mat_t& mat);
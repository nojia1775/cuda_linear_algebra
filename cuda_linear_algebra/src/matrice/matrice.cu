#include "matrice/matrice.hpp"
#include <iostream>
#include <stdio.h>

mat_t   init_mat(size_t row, size_t col, const std::vector<float>& data)
{
    if (row * col == 0)
        throw std::runtime_error("init_mat error: row and col must be greater than 0");

    if (row * col != data.size())
        throw std::runtime_error("init_mat error: row * col must be equal to data.size");

    mat_t   mat;
    mat.col = col;
    mat.row = row;

    try
    {
        mat.data = new float[data.size()];
    }
    catch(const std::bad_alloc& e)
    {
        throw std::runtime_error(e.what());
    }

    for (int i = 0 ; i < data.size() ; i++)
        mat.data[i] = data[i];

    return mat;
}

void    display_mat(const mat_t& mat)
{
    for (int i = 0 ; i < mat.row ; i++)
    {
        for (int j = 0 ; j < mat.col ; j++)
        {
            if (i == 0 && j == 0)
                printf("[\n");
            if (j == 0)
                printf("[");
            printf("\t%f", mat.data[i * mat.row + j]);
            if (j == mat.col - 1)
                printf("]\n");
            if (i == mat.row - 1 && j == mat.col - 1)
                printf("]\n");
        }
    }
}
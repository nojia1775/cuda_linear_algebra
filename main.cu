#include "cuda_linear_algebra/include/cuda_linear_algebra.hpp"
#include <iostream>
#include <cuda/cmath>

int main(void)
{   
    try
    {
        vec_t a = init_vec(1e9);
        vec_t b = init_vec(1e9);
        vec_add(a, b);
    }
    catch (const std::exception& e)
    {
        std::cerr << e.what() << std::endl;
        return 1;
    }
    return 0;
}
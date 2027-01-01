#include "cuda_linear_algebra/include/cuda_linear_algebra.hpp"
#include <iostream>
#include <cuda/cmath>

int main(void)
{   
    try
    {
        vec_t a;

        a = init_vec({34567, 0});
        vec_t b = a;

    }
    catch (const std::exception& e)
    {
        std::cerr << e.what() << std::endl;
        return 1;
    }
    return 0;
}
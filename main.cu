#include "cuda_linear_algebra/include/cuda_linear_algebra.hpp"
#include <iostream>

int main(void)
{   
    try
    {
        vec_t a;

        a = init_vec({34567, 0});
        std::cout << "norm(A) = " << vec_norm(a) << std::endl;
    }
    catch (const std::exception& e)
    {
        std::cerr << e.what() << std::endl;
        return 1;
    }
    return 0;
}
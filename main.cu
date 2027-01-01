#include "cuda_linear_algebra/include/cuda_linear_algebra.hpp"
#include <iostream>

int main(void)
{

    
    try
    {
        vec_t a, b;
        float c;

        a = init_vec(10);
        std::cout << "A =" << std::endl;
        display_vec(a);

        b = init_vec(10);
        std::cout << "B =" << std::endl;
        display_vec(b);

        c = dot_product(a, b);
        std::cout << "C = A . B = " << std::endl;
        std::cout << "C = " << c << std::endl;
    }
    catch (const std::exception& e)
    {
        std::cerr << e.what() << std::endl;
        return 1;
    }
    return 0;
}
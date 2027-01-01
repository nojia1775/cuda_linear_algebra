#include "cuda_linear_algebra/include/cuda_linear_algebra.hpp"
#include <iostream>

int main(void)
{   
    try
    {
        vec_t a, b, c;

        a = init_vec({1, 2, 3});
        std::cout << "A =" << std::endl;
        display_vec(a);

        b = init_vec({3, 1, 2});
        std::cout << "B =" << std::endl;
        display_vec(b);

        c = cross_product(a, b);
        std::cout << "C = A x B = " << std::endl;
        display_vec(c);
    }
    catch (const std::exception& e)
    {
        std::cerr << e.what() << std::endl;
        return 1;
    }
    return 0;
}
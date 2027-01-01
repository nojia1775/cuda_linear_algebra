#include "cuda_linear_algebra/include/cuda_linear_algebra.hpp"
#include <iostream>

int main(void)
{

    vec_t a, b, c;

    try
    {
        a = init_vec(10);
        std::cout << "A =" << std::endl;
        display_vec(a);

        b = init_vec(10);
        std::cout << "B =" << std::endl;
        display_vec(b);

        c = vec_add(a, b);
        std::cout << "C = A + B = " << std::endl;
        display_vec(c);
    }
    catch (const std::exception& e)
    {
        std::cerr << e.what() << std::endl;
        return 1;
    }
    return 0;
}
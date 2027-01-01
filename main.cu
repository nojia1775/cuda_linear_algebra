#include "cuda_linear_algebra/include/matrice.hpp"
#include <iostream>

int main(void)
{

    mat_t   a;

    try
    {
        a = init_matrice(2, 2, {1, 2, 3, 4});
    }
    catch (std::runtime_error e)
    {
        std::cerr << e.what() << std::endl;
        return 1;
    }
    
    display_mat(a);
    return 0;
}
#include <cstddef>

extern "C" {
    void fortran_main();
// First check for Intel and then GNU
#if defined(__INTEL_CLANG_COMPILER)
    void for_rtl_init_(int *argc, char **argv);
    void for_rtl_finish_();
#elif defined(__GNUC__) && !defined(__INTEL_CLANG_COMPILER)
    void _gfortran_set_args(int argc, char **argv);
    void _gfortran_set_options(int num, int *options);
#endif
}

int main(int argc, char **argv) {

#if defined(__INTEL_CLANG_COMPILER)
    for_rtl_init_(&argc, argv);
#elif defined(__GNUC__) && !defined(__INTEL_CLANG_COMPILER)
    _gfortran_set_args(argc, argv);
    _gfortran_set_options(0, nullptr);
#endif

    fortran_main();

#if defined(__INTEL_CLANG_COMPILER)
    for_rtl_finish_();
#endif

    return 0;
}


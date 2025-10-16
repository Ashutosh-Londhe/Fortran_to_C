#include <stdio.h>

#define F_ACC_2D(i, j, nrow, ncol) ((i) + (j)*(nrow))
#define C_ACC_2D(i, j, nrow, ncol) ((i)*ncol + (j))

// C function to sum all elements of Fortran-style column-major array
extern "C"
double c_sum_array(const double *arr, int nrow, int ncol) {
    double sum = 0.0;

    for (int j = 0; j < ncol; j++) {
        for (int i = 0; i < nrow; i++) {
            sum += arr[F_ACC_2D(i, j, nrow, ncol)];
        }
    }

    printf("C side sum = %f\n", sum);
    return sum;
}

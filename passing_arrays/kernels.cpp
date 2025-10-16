#include <stdlib.h>

extern "C" {
// Case A: update Fortran-allocated array
void update_array(double *arr, int n) {
    for (int i = 0; i < n; i++) {
        arr[i] += 10.0;  // add 10 to each element
    }
}

// Case B: allocate in C and fill
void alloc_and_fill(void **ptr, int n) {
    double *tmp = (double*) malloc(n * sizeof(double));
    for (int i = 0; i < n; i++) {
        tmp[i] = (double)(i + 1) * 2.0;  // fill with 2,4,6,8,...
    }
    *ptr = tmp;
}

// Free memory allocated in C
void free_ptr(void *ptr) {
    free(ptr);
}
}

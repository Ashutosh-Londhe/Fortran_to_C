program test_fortran_c
    use iso_c_binding
    implicit none

    interface
        function c_sum_array(arr, nrow, ncol) bind(C, name="c_sum_array")
            use iso_c_binding
            implicit none
            real(c_double), intent(in) :: arr(*)
            integer(c_int), value :: nrow, ncol
            real(c_double) :: c_sum_array
        end function
    end interface

    integer(c_int), parameter :: nrow = 3, ncol = 4
    real(c_double) :: A(nrow, ncol)
    real(c_double) :: sum_fortran, sum_c
    integer :: i, j

    ! Fill array with known values
    do j = 1, ncol
        do i = 1, nrow
            A(i, j) = dble((j - 1) * nrow + i)
        end do
    end do

    ! Compute sum in Fortran
    sum_fortran = sum(A)

    ! Call C function to compute sum
    sum_c = c_sum_array(A, nrow, ncol)

    print *, "Fortran sum = ", sum_fortran
    print *, "C sum       = ", sum_c

    if (abs(sum_fortran - sum_c) < 1.0d-12) then
        print *, "Success!"
    else
        print *, "Failed!"
    end if

end program test_fortran_c

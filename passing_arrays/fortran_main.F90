program test_interop
    use iso_c_binding
    implicit none

    ! ---- Interfaces to C ----
    interface
        subroutine update_array(arr, n) bind(C, name="update_array")
            use iso_c_binding
            integer(c_int), value :: n
            real(c_double) :: arr(n)
        end subroutine update_array

        subroutine alloc_and_fill(ptr, n) bind(C, name="alloc_and_fill")
            use iso_c_binding
            integer(c_int), value :: n
            type(c_ptr) :: ptr
        end subroutine alloc_and_fill

        subroutine free_ptr(ptr) bind(C, name="free_ptr")
            use iso_c_binding
            type(c_ptr), value :: ptr
        end subroutine free_ptr
    end interface

    ! ---- Variables ----
    integer, parameter :: nA = 5, nB = 4
    real(c_double), allocatable :: arrA(:)
    type(c_ptr) :: cptrB
    real(c_double), pointer :: fptrB(:)

    ! ---- Executable section ----

    ! Case A: Fortran allocates, C updates
    allocate(arrA(nA))
    arrA = 1.0d0
    print *, "Fortran: before update, arrA = ", arrA

    call update_array(arrA, nA)
    print *, "Fortran: after update, arrA = ", arrA

    ! Free Fortran allocation
    deallocate(arrA)
    print *, "Fortran: arrA deallocated"

    ! Case B: C allocates, Fortran accesses
    cptrB = c_null_ptr
    call alloc_and_fill(cptrB, nB)

    call c_f_pointer(cptrB, fptrB, [nB])
    print *, "Fortran: fptrB values = ", fptrB

    ! Free C allocation
    call free_ptr(cptrB)
    print *, "Fortran: C memory freed"

end program test_interop


SUBROUTINE fortran_main() BIND(C, name="fortran_main")
    USE, INTRINSIC :: ISO_C_BINDING
    IMPLICIT NONE

    INTEGER :: argc, i, len
    CHARACTER(len=64) :: temp

    argc = command_argument_count()
    PRINT *, "Number of command line arguments: ", argc

    DO i = 1, argc
        CALL get_command_argument(i, temp, len)
        PRINT *, TRIM(temp)
    END DO
END SUBROUTINE fortran_main


subroutine allocate
    use arrays
    use global_numbers 
    implicit none

    ! Asignar memoria para las mallas en las direcciones x e y
    allocate(x(1:Nx, 1:Ny))
    allocate(y(1:Nx, 1:Ny))

    ! Asignar memoria para los campos escalares en la malla bidimensional
    allocate(u(1:nvars, 1:Nx, 1:Ny))
    allocate(u_p(1:nvars, 1:Nx, 1:Ny))
    allocate(rhs_u(1:nvars, 1:Nx, 1:Ny))

    ! Asignar memoria para los arreglos utilizados en el método de RK4
    allocate(K1_u(1:nvars, 1:Nx, 1:Ny))
    allocate(K2_u(1:nvars, 1:Nx, 1:Ny))
    allocate(K3_u(1:nvars, 1:Nx, 1:Ny))
    allocate(K4_u(1:nvars, 1:Nx, 1:Ny))
end subroutine allocate


subroutine BC
    use arrays
    use global_numbers
    implicit none

    ! Aplicar condiciones de contorno periódicas en ambas direcciones
    ! En la dirección x
    u(1:Nx, 1, :) = u(Nx, 1:Ny, :)
    u(Nx+1, 1:Ny, :) = u(1, 1:Ny, :)
    ! En la dirección y
    u(1:Nx, 1:Ny, 1) = u(1:Nx, 1:Ny, Ny)
    u(1:Nx, 1:Ny, Ny+1) = u(1:Nx, 1:Ny, 1)
end subroutine BC


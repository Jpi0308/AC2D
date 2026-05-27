
subroutine grid

  use arrays
  use global_numbers

  implicit none

  integer :: i,j

  dx  = ( xmax - xmin ) / dble(Nx)
  dy  = ( ymax - ymin ) / dble(Ny)

    do i = 1, Nx
        do j = 1, Ny
            x(i, j) = xmin + dble(i-1) * dx
            y(i, j) = ymin + dble(j-1) * dy
        end do
    end do
  dt = courant*minval([dx**2,dy**2])/gamma
end subroutine grid

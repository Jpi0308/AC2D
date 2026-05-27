
subroutine rhs

  use arrays
  use global_numbers

  implicit none

  integer :: i, j

  real(kind=8) :: idx, idy

  idx  = 1.0D0/dx
  idy  = 1.0D0/dy
  do i=2,Nx
	do j=2, Ny
     		rhs_u(1, i, j) = gamma*((u(1, i+1, j)-2.0d0*u(1, i, j)+u(1, i-1, j))*idx**2 + &
                            (u(1, i, j+1)-2.0d0*u(1, i, j)+u(1, i, j-1))*idy**2)-&
                            gamma*(u(1, i, j)**2-1.0d0)*u(1, i, j)/(eps**2)
  	end do
  end do
end subroutine rhs



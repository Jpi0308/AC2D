!===================================================
! This is the subroutine of the integration method: 
! Runge-Kutta of 2-order 
!===================================================

subroutine RK2

  use arrays
  use global_numbers


  implicit none

  integer k,n,i,j
  real(kind=8) dt_temp

  u_p(:,:,:) = u(:,:,:) 

  do k=1,2

     call rhs

     if (k.eq.1) then
            dt_temp = dt
            do i = 1, Nx
                do j = 1, Ny
                    u(1, i, j) = u_p(1, i, j) + dt_temp * rhs_u(1, i, j)
                end do
            end do
     
     else if (k.eq.2) then       
            dt_temp = 0.5d0 * dt
            do i = 1, Nx
                do j = 1, Ny
                    u(1, i, j) = 0.5d0 * (u_p(1, i, j) + u(1, i, j)) + dt_temp * rhs_u(1, i, j)
                end do
            end do       
     end if

     call BC

  end do
  
end subroutine RK2

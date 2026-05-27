
subroutine initial

  use arrays
  use global_numbers

  implicit none

  integer i,j,k,m, N_it
  real(kind=8), dimension(1:50) :: phi
  real(kind=8), dimension(1:50) :: beta
  real(kind=8), dimension(1:50) :: k_
  real(kind=8) L, dB0, dBx, u1

  L = 1.0d0
  dB0  = 0.1d0
  N_it = 50

  do m = 1,N_it
     k_(m) = 2.0d0*pii*m/L
  end do

  do m = 1,N_it

        beta(m) = 2.0d0*dB0/(N_it * sqrt(dble(m)**2))

        call random_number(u1)

        phi(m) = 2.0d0*pii*u1

     end do
     
        do i = 1, Nx
        	do j = 1, Ny
            		dBx = 0.0d0
            		do m = 1, N_it
               			 dBx = dBx + beta(m) * dble(m) * sin(k_(m) * x(i, j) + phi(m))
            		end do
            		u(1, i, j) = dBx
        	end do
    	end do
     


end subroutine initial









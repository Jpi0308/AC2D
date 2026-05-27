 
program main

  use global_numbers

  implicit none

  integer i,j,k,Nxx,Nyy,Ntt
  integer every_0Dt, every_2Dt

  Namelist /BHtoy_Input/ xmin, xmax, ymin, ymax, & 
       res_num, Nxx, Nyy, courant, Ntt, &
       every_0Dt, every_2Dt, &
       integrator, &
       nvars, r0, Amp, sigma, gamma, &
       eps

  open (3, file='input.par', status = 'old' )
  read (3, nml = BHtoy_Input)
  close(3)

  pii   = 4.0d0*atan(1.0d0)

  Nx  = 2**(res_num-1)*Nxx
  Ny  = 2**(res_num-1)*Nyy
  Nt  = 2**(res_num-1)*Ntt

  every_0D = 2**(res_num-1)*every_0Dt
  every_2D = 2**(res_num-1)*every_2Dt

  call check_parameters

  call cpu_time(cpu_it)
  call evolve
  call cpu_time(cpu_ft)

  call Info_Screen

  print *, '=================================='
  print *, '======  CAFE_WAVE_1D_code  ======='
  print *, '=================================='

end program main


  

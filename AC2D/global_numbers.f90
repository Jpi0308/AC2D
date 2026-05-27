 
module global_numbers

  ! Grid Variables
  real(kind=8) xmin, xmax
  real(kind=8) ymin, ymax
  real(kind=8) dx, dy 
  real(kind=8) t, dt, courant
  integer Nx, Ny, Nt 
  integer every_0D, every_2D
  integer res_num
  real(kind=8) pii

  ! Hydro Variables
  real(kind=8) amp
  real(kind=8) r0
  real(kind=8) sigma
  integer nvars
  real(kind=8) gamma
  real(kind=8) eps
  
  ! Integrators
  character(len=20) :: integrator

  !Parameters to compute the CPU time
  real (kind=8) cpu_it
  real (kind=8) cpu_ft
  real (kind=8) cpu_t

end module global_numbers


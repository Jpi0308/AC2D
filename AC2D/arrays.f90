
  module arrays

  implicit none

  ! --------------- arrays for grid ---------------------
  
  real(kind=8), allocatable, dimension (:,:) :: x
  real(kind=8), allocatable, dimension (:,:) :: y	
  ! --------------- arrays for hydro --------------------

  ! Vector (phi,psi,pi)
  real(kind=8), allocatable, dimension (:,:,:) :: u
  real(kind=8), allocatable, dimension (:,:,:) :: u_p
  real(kind=8), allocatable, dimension (:,:,:) :: rhs_u

  ! --------------- arrays for RK4 ----------------------
  
  real(kind=8), allocatable, dimension (:,:,:) :: K1_u  
  real(kind=8), allocatable, dimension (:,:,:) :: K2_u
  real(kind=8), allocatable, dimension (:,:,:) :: K3_u
  real(kind=8), allocatable, dimension (:,:,:) :: K4_u

  end module arrays

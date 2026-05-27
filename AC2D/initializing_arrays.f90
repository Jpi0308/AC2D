
  subroutine initializing_arrays
 
  use arrays
  use global_numbers

  implicit none 


 ! --------------- arrays for grid ---------------------

   x  = 0.0d0
   y  = 0.0d0	
 ! --------------- arrays for wave  -------------------- 
   
   u     = 0.0d0
   u_p   = 0.0d0
   rhs_u = 0.0d0

 ! --------------- arrays for RK4 ----------------------  

   K1_u = 0.0d0
   K2_u = 0.0d0
   K3_u = 0.0d0
   K4_u = 0.0d0

  end subroutine initializing_arrays

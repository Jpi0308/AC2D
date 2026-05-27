
  subroutine Info_Screen

  use global_numbers

  implicit none

 
  print *, '*****************************************'  
  print *, '***** Some numbers to the Sceen *********'
  print *, '*****************************************'
  print *, 'xmin  =',xmin
  print *, 'xmax  =',xmax
  print *, 'dx  =',dx
  print *, 'ymin  =',ymin
  print *, 'ymax  =',ymax
  print *, 'dy  =',dy
  print *, 'dt  =',dt
  print *, 'courant =',courant
  print *, 'Nt  =',Nt
  print *, 'Final time =',dt*dble(Nt)
  print *, 'every_2D =',every_2D
  print *, 'Number of time blocks =',Nt/every_2D
  print *, 'integrator =',integrator
  print *, '*****************************************'
  print *, '*****************************************'

  end subroutine Info_Screen


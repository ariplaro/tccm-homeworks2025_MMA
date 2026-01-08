program dynamic
use subroutines   
use energies

     implicit none
     integer, parameter :: rk = selected_real_kind(14,17)!real kind
     integer, parameter :: ik = selected_int_kind(8)!integer kind
     integer(ik) :: nat,nconf,iu
     real(rk),allocatable :: coord(:,:,:),boxlen(:,:),distance(:,:)
     real(rk) :: Vlj

call Read_xyz(nat,nconf,coord,boxlen) 
call Distances(coord,distance,nat)

  Vlj = V(nat, distance)      ! We are calling the function C in the "energies" module"
  open(newunit=iu, file="dyn.out", status="old", position="append", action="write")

  write(iu,*)                     
  write(iu,'(A,1X,F12.6,1X,A)') "Lennard-Jones potential:", Vlj, "kJ/mol"
  
  close(iu)

use module_acceleration

endprogram !dynamic


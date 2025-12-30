program dynamic
use subroutines   
use energies_module

     implicit none
     integer, parameter :: rk = selected_real_kind(14,17)!real kind
     integer, parameter :: ik = selected_int_kind(8)!integer kind
     integer(ik) :: nat,nconf
     real(rk),allocatable :: coord(:,:,:),boxlen(:,:),distance(:,:)

call Read_xyz(nat,nconf,coord,boxlen) 
call Distances(coord,distance,nat)
call V(nat, distance)

endprogram !dynamic


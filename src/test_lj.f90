program test_lj
  use lj_potential
  implicit none

  integer :: Natoms
  double precision :: epsilon, sigma, Vtot
  double precision, allocatable :: distance(:,:)

  Natoms  = 2
  epsilon = 0.997d0
  sigma   = 3.405d0

  allocate(distance(Natoms,Natoms))
  distance = 0.0d0
  distance(1,2) = 4.0d0
  distance(2,1) = 4.0d0

  Vtot = V(epsilon, sigma, Natoms, distance)

  print *, "V_LJ =", Vtot

  deallocate(distance)
end program test_lj


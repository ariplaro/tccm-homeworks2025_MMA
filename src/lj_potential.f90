double precision function V(epsilon, sigma, Natoms, distance)
  implicit none

  integer, intent(in) :: Natoms
  double precision, intent(in) :: epsilon, sigma
  double precision, intent(in) :: distance(Natoms, Natoms)

  integer :: i, j
  double precision :: r, sr6, sr12
  




end function V

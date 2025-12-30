module lj_potential
  implicit none
contains
  double precision function V(epsilon, sigma, nat, distance)
    implicit none

    integer, intent(in) :: nat
    double precision, intent(in) :: epsilon, sigma
    double precision, intent(in) :: distance(nat, nat)

    integer :: i, j
    double precision :: r, sr6, sr12


    V = 0.0d0
    do i = 1, nat
      do j = i+1, nat
        r = distance(i, j)
        if (r > 0.0d0) then
          sr6 = (sigma/r)**6
          sr12 = (sigma/r)**12
          V = V + 4.0d0*epsilon*(sr12-sr6)
        endif
      enddo
    enddo
  end function V
end module lj_potential

program dynamic
  use subroutines
  use energies
!  use module_verlet
  !INCLUIR MODULO DE ACELERACIONES DE LA SEÑORA ARIADNA NAVA

  implicit none
  integer, parameter :: rk = selected_real_kind(14,17)
  integer, parameter :: ik = selected_int_kind(8)

  integer(ik) :: nat, nconf
  integer :: step, nsteps, M, iu_out, iu_xyz, i

  real(rk), allocatable :: coord_in(:,:,:), boxlen(:,:)
  real(rk), allocatable :: coord(:,:), vel(:,:), acc(:,:), distance(:,:), mass(:)

  real(rk) :: dt
  real(rk) :: epsilon, sigma
  real(rk) :: Vlj, Tkin, Etot
  real(rk) :: time_ps

  ! -------------------------
  ! Parameters of the statement
  ! -------------------------
  dt     = 0.02_rk
  nsteps = 1000
  M      = 10

  epsilon = 0.997_rk
  sigma   = 3.405_rk

  ! -------------------------
  ! Input reading
  ! -------------------------
  call Read_xyz(nat, nconf, coord_in, boxlen)

  allocate(coord(nat,3), vel(nat,3), acc(nat,3), distance(nat,nat), mass(nat))

  ! Use the first configuration as a initial state
  do i = 1, nat
     coord(i,1) = coord_in(1,i,1)
     coord(i,2) = coord_in(2,i,1)
     coord(i,3) = coord_in(3,i,1)
     mass(i)    = coord_in(4,i,1)
  end do

  vel(:,:) = 0.0_rk

  ! energías (con tus funciones)
     Vlj  = V(nat, distance)
     Tkin = T_kinetic(nat, vel, mass)
     Etot = E_total(Tkin, Vlj)

  ! escribir en dyn.out
open(newunit=iu_out, file="dyn.out", status="unknown", position="append", action="write")

write(iu_out,*)
write(iu_out,'(A)') "==================== Initial Energies ===================="

write(iu_out,'(A,1X,ES16.8,1X,A)') &
     "Lennard-Jones potential:", Vlj, "kJ/mol"

write(iu_out,'(A,1X,ES16.8,1X,A)') &
     "Kinetic energy:",          Tkin, "kJ/mol"

write(iu_out,'(A,1X,ES16.8,1X,A)') &
     "Total energy:",            Etot, "kJ/mol"

write(iu_out,'(A)') "================================================="

close(iu_out)

end program dynamic

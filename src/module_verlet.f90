module verlet
  use subroutines          ! compute_distances
  use acceleration  ! compute_acc
contains
  ! Velocity-Verlet (un paso)
  subroutine verlet_step(nat, dt, coord, vel, mass, epsilon, sigma, distance, acc)
    implicit none
    integer, parameter :: rk = selected_real_kind(14,17)
    integer, intent(in)     :: nat
    real(rk), intent(in)    :: dt
    real(rk), intent(inout) :: coord(nat,3)
    real(rk), intent(inout) :: vel(nat,3)
    real(rk), intent(in)    :: mass(nat)
    real(rk), intent(in)    :: epsilon, sigma
    real(rk), intent(inout) :: distance(nat,nat)
    real(rk), intent(inout) :: acc(nat,3)

    real(rk) :: acc_new(nat,3)

    ! 1) posiciones
    coord(:,:) = coord(:,:) + vel(:,:)*dt + 0.5_rk*acc(:,:)*dt*dt

    ! 2) media velocidad
    vel(:,:) = vel(:,:) + 0.5_rk*acc(:,:)*dt

    ! 3) nuevas distancias + aceleraciones
    call compute_distances(nat, coord, distance)
    call compute_acc(nat, coord, mass, distance, epsilon, sigma, acc_new)

    ! 4) terminar velocidades
    vel(:,:) = vel(:,:) + 0.5_rk*acc_new(:,:)*dt

    acc(:,:) = acc_new(:,:)

  end subroutine verlet_step

end module verlet

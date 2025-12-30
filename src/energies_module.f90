module energies
        implicit none

        contains
        
        double precision function V(nat, distance)
                implicit none

                integer, intent(in) :: nat
                double precision, intent(in) :: distance(nat, nat)

                integer :: i, j, iu
                double precision :: r, sr6, sr12
                double precision :: epsilon, sigma
                

                epsilon = 0.997d0
                sigma   = 3.405d0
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

                open(newunit=iu, file="dyn.out", status="old", position="append", action="write")

                write(iu,*) "Lennard-Jones potential:"
                write(iu,*) V

                close(iu)

        end function V


        double precision function T_kinetic(nat, velocity, mass)
                integer, intent(in) :: nat
                integer :: i
                double precision, intent(in) :: velocity(nat, 3)
                double precision, intent(in) :: mass(nat)
        
                T_kinetic = 0.00d0
        
                do i = 1, nat
                        T_kinetic = T_kinetic + (mass(i) * ((velocity(i, 1))**2 + (velocity(i, 2))**2 + (velocity(i, 3))**2))
                end do
        
                T_kinetic = 0.5d0 * T_kinetic

        end function T_kinetic

        double precision function E_total(kin_e, pot_e)
                double precision, intent(in) :: kin_e, pot_e
                
                E_total = kin_e + pot_e
        end function E_total

end module energies

module energies
        implicit none

        contains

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

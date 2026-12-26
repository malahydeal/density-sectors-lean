/-
Axiom audit for DensitySectors. Build with: lake build Audit
Every headline theorem should depend only on the standard three
axioms: propext, Classical.choice, Quot.sound. No sorryAx.
-/
import DensitySectors

open LeanDirac.V2

#print axioms density_sector_mass_a_pos
#print axioms density_sector_mass_b_pos
#print axioms density_sector_mass_a_at_lab
#print axioms density_modal_square_a_splits
#print axioms density_modal_square_b_splits
#print axioms density_modal_square_a_continuum
#print axioms density_modal_square_b_continuum
#print axioms density_remainder_bound
#print axioms density_sector_weight_at_critical
#print axioms density_sector_a_dirac_equation
#print axioms density_sector_b_dirac_equation

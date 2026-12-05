module

public import Statements
public import Solution
public import OeisA264745.Proof

/-!
# Verify

Proves the statements of `Statements.lean` from the proof module and from `Solution.lean`, proves
that the definitions of `Statements.lean` agree with the copies used there, and prints the axioms.
The definition `A001566` is recursive, so the copies are shown equal by induction; the copies of
`A` and `rowGF` are equal by unfolding.
-/

@[expose] public section

namespace Verify

/-! ## Bridge: `Statements` and the proof module (namespace `A264745`) -/

theorem A001566_eq : Statements.A264745.A001566 = A264745.A001566 := by
  funext n
  induction n with
  | zero => rw [Statements.A264745.A001566, A264745.A001566]
  | succ n ih => rw [Statements.A264745.A001566, A264745.A001566, ih]

/-! ## Bridge: `Statements` and `Solution` (namespace `OeisA264745`) -/

theorem solution_A001566_eq : Statements.A264745.A001566 = OeisA264745.A001566 := by
  funext n
  induction n with
  | zero => rw [Statements.A264745.A001566, OeisA264745.A001566]
  | succ n ih => rw [Statements.A264745.A001566, OeisA264745.A001566, ih]

/-! ## The statements -/

theorem A264745_rowGF : Statements.A264745.RowGF := by
  unfold Statements.A264745.RowGF
  rw [A001566_eq]
  exact A264745.row_gf

theorem A264745_printedFormFails : Statements.A264745.PrintedFormFails := by
  unfold Statements.A264745.PrintedFormFails
  rw [A001566_eq]
  exact A264745.printed_form_fails

/-- The theorem of `Solution.lean` has the type recorded in `Statements.lean`. -/
theorem solution_row_gf : Statements.A264745.RowGF := by
  unfold Statements.A264745.RowGF
  rw [solution_A001566_eq]
  exact OeisA264745.row_gf

end Verify

#print axioms Verify.A264745_rowGF
#print axioms Verify.A264745_printedFormFails
#print axioms Verify.solution_row_gf
#print axioms OeisA264745.row_gf

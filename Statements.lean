module

public import Mathlib

/-!
# Statements

The claim of this repository, isolated from its proof. This file imports only Mathlib and contains
no proofs. `Verify.lean` proves `Statements.A264745.RowGF` and
`Statements.A264745.PrintedFormFails` from the proof module, and `Statements.A264745.RowGF` from
`Solution.lean`, and prints the axioms used.

`RowGF` is the claim of this repository. `PrintedFormFails` records why the statement differs from
the line printed in the entry; an earlier Lean proof of that fact by another person is credited in
`README.md`.

"Entry" means the page https://oeis.org/A264745 as read on 2026-12-05.
-/

@[expose] public section

namespace Statements

namespace A264745

open PowerSeries

/-- A264745, name line: A(n,k) = Fibonacci(2^(n-1)*(2*k-1) + 1), n, k >= 1 (`Nat.fib` is
Mathlib's Fibonacci sequence, F(0) = 0, F(1) = 1). -/
def A (n k : ℕ) : ℕ := Nat.fib (2 ^ (n - 1) * (2 * k - 1) + 1)

/-- A001566 (offset 0), name line: a(0) = 3; thereafter a(n) = a(n-1)^2 - 2. -/
def A001566 : ℕ → ℤ
  | 0 => 3
  | n + 1 => A001566 n ^ 2 - 2

/-- The ordinary generating function of row n: Sum_{k>=1} A(n,k) x^k. -/
noncomputable def rowGF (n : ℕ) : ℤ⟦X⟧ :=
  PowerSeries.mk fun k => if k = 0 then 0 else (A n k : ℤ)

/-- Formula line of A264745: "Conjectured g.f. for row n: x*(A000045(2^(n-1)+1) -
A000045(2^(n-1)-1)*x)/(1 - A001566(n)*x + x^2), n >= 1."  The statement has A001566(n-1)
in place of A001566(n) (see `PrintedFormFails`); it is written with the denominator cleared, as
an identity of formal power series over the integers:
(Sum_{k>=1} A(n,k) x^k) * (1 - A001566(n-1)*x + x^2) = x*(F(2^(n-1)+1) - F(2^(n-1)-1)*x).
Source: https://oeis.org/A264745, formula section. -/
def RowGF : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    rowGF n * (1 - C (A001566 (n - 1)) * X + X ^ 2)
      = X * (C (Nat.fib (2 ^ (n - 1) + 1) : ℤ) - C (Nat.fib (2 ^ (n - 1) - 1) : ℤ) * X)

/-- The formula exactly as printed in the entry, with A001566(n), is false for n = 1. Source:
https://oeis.org/A264745, formula section. -/
def PrintedFormFails : Prop :=
  rowGF 1 * (1 - C (A001566 1) * X + X ^ 2)
    ≠ X * (C (Nat.fib (2 ^ (1 - 1) + 1) : ℤ) - C (Nat.fib (2 ^ (1 - 1) - 1) : ℤ) * X)

end A264745

end Statements

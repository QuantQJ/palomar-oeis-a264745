module

public import Mathlib
public import OeisA264745.Proof

/-!
# The row generating functions of OEIS A264745

OEIS A264745 (https://oeis.org/A264745, by L. Edson Jeffery, Nov 23 2015; offset 1) is the
rectangular array

> A(n,k) = Fibonacci(2^(n-1)*(2*k-1) + 1), n,k >= 1.

Its rows begin 1, 3, 8, 21, ... (n = 1); 2, 13, 89, 610, ... (n = 2); 5, 233, 10946, ... (n = 3).
A formula line of the entry reads:

> Conjectured g.f. for row n: x*(A000045(2^(n-1)+1) - A000045(2^(n-1)-1)*x)/(1 - A001566(n)*x + x^2), n >= 1.

A000045 is the Fibonacci sequence and A001566 is "a(0) = 3; thereafter, a(n) = a(n-1)^2 - 2"
(3, 7, 47, 2207, ...; offset 0), so A001566(m) is the Lucas number L(2^(m+1)).

With A001566(n) as printed the formula is false: for n = 1 the row 1, 3, 8, 21, ... has
generating function x/(1 - 3x + x^2), and A001566(1) = 7. This file states the formula with
A001566(n-1) in place of A001566(n), for every n >= 1, with the denominator cleared, as an
identity of formal power series with integer coefficients:

  (Sum_{k>=1} A(n,k) x^k) * (1 - A001566(n-1)*x + x^2) = x*(F(2^(n-1)+1) - F(2^(n-1)-1)*x).

Equivalently: A(n,1) = F(2^(n-1)+1), A(n,2) = A001566(n-1)*A(n,1) - F(2^(n-1)-1), and
A(n,k+2) = A001566(n-1)*A(n,k+1) - A(n,k) for k >= 1.

This file is `Challenge.lean` with the proof filled in. The proof is `A264745.row_gf` of the
module `OeisA264745.Proof`, which is stated for definitions with the same text in the namespace
`A264745`; the first step of the proof below shows that the two copies of A001566 are equal.
-/

@[expose] public section

namespace OeisA264745

open PowerSeries

/-- A264745, name line: A(n,k) = Fibonacci(2^(n-1)*(2*k-1) + 1), n, k >= 1 (`Nat.fib` is
Mathlib's Fibonacci sequence, F(0) = 0, F(1) = 1). `n - 1` and `2 * k - 1` are subtractions of
natural numbers, used only for n >= 1 and k >= 1. -/
def A (n k : ℕ) : ℕ := Nat.fib (2 ^ (n - 1) * (2 * k - 1) + 1)

/-- A001566 (offset 0), name line: a(0) = 3; thereafter a(n) = a(n-1)^2 - 2. The values are
3, 7, 47, 2207, ... -/
def A001566 : ℕ → ℤ
  | 0 => 3
  | n + 1 => A001566 n ^ 2 - 2

/-- The ordinary generating function of row n, Sum_{k>=1} A(n,k) x^k, as a formal power series
with integer coefficients (the coefficient of x^0 is 0). -/
noncomputable def rowGF (n : ℕ) : ℤ⟦X⟧ :=
  PowerSeries.mk fun k => if k = 0 then 0 else (A n k : ℤ)

/-- **The generating function of row n of OEIS A264745**, for every n >= 1. Formula line of the
entry: "Conjectured g.f. for row n: x*(A000045(2^(n-1)+1) - A000045(2^(n-1)-1)*x)/(1 -
A001566(n)*x + x^2), n >= 1." The statement has A001566(n-1) in place of the printed A001566(n)
(with A001566(n) the formula is false for n = 1), and the denominator is cleared:
(Sum_{k>=1} A(n,k) x^k) * (1 - A001566(n-1)*x + x^2) = x*(F(2^(n-1)+1) - F(2^(n-1)-1)*x) in
ℤ⟦X⟧. `C c` is the constant power series c and `X` the variable. -/
theorem row_gf (n : ℕ) (hn : 1 ≤ n) :
    rowGF n * (1 - C (A001566 (n - 1)) * X + X ^ 2)
      = X * (C (Nat.fib (2 ^ (n - 1) + 1) : ℤ) - C (Nat.fib (2 ^ (n - 1) - 1) : ℤ) * X) := by
  have hL : A001566 = _root_.A264745.A001566 := by
    funext j
    induction j with
    | zero => rw [A001566, _root_.A264745.A001566]
    | succ j ih => rw [A001566, _root_.A264745.A001566, ih]
  rw [hL]
  exact _root_.A264745.row_gf n hn

end OeisA264745

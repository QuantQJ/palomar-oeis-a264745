# The row generating functions of OEIS A264745

Lean 4 / Mathlib proof of the generating function of row n of
[A264745](https://oeis.org/A264745), the array A(n,k) = Fibonacci(2^(n-1)*(2k-1) + 1), n, k >= 1:

    (Sum_{k>=1} A(n,k) x^k) * (1 - A001566(n-1)*x + x^2) = x*(F(2^(n-1)+1) - F(2^(n-1)-1)*x)   for all n >= 1,

an identity of formal power series with integer coefficients (theorem `OeisA264745.row_gf`).
A001566 is a(0) = 3, a(m) = a(m-1)^2 - 2 (3, 7, 47, 2207, ...).

The formula section of the entry (by L. Edson Jeffery, Nov 23 2015) has: "Conjectured g.f. for
row n: x*(A000045(2^(n-1)+1) - A000045(2^(n-1)-1)*x)/(1 - A001566(n)*x + x^2), n >= 1." The
theorem has **A001566(n-1) where the entry prints A001566(n)**. With A001566(n) the formula is
false for n = 1: row 1 is 1, 3, 8, 21, ... with generating function x/(1 - 3x + x^2), and
A001566(1) = 7.

## Files

- `Challenge.lean`: the definitions and the statement, with `sorry` in place of the proof. Imports only Mathlib.
- `Solution.lean`: the same text with the proof, which uses `OeisA264745/Proof.lean`.
- `OeisA264745/Proof.lean`: the proof, ported to Lean's module system from `lean-verified/Proofs/A264745.lean` of
  [QuantQJ/oeis-proofs](https://github.com/QuantQJ/oeis-proofs/tree/68a3540e7bf787f7332b67f20e4e9f3a7b86cc0a/lean-verified) with no change to statements or proofs
  (`PORTING.md`).
- `Statements.lean`: the claims as `Prop`s, importing only Mathlib, with no proofs.
- `Verify.lean`: proves the `Prop`s of `Statements.lean` from the proof and from `Solution.lean`, and prints the axioms.
- `comparator.json`, `formalization.yaml`: Palomar registry metadata. `formalization.yaml` lists the
  differences between the Lean statements and the wording of the OEIS entry (`fidelity.divergences`).
- `verification/`: record of the local build and checks.

## Earlier Lean proof by another person for the same entry

That the formula **as printed** (with A001566(n)) is false was proved in Lean earlier:
[lefttosolve.com/p/oeis-a264745](https://lefttosolve.com/p/oeis-a264745), credited there to
agchua, 2026-11-28 ([pull request 22999](https://github.com/lefttosolve2/open-math-agents/pull/22999)). The Lean statement refuted
there is the printed identity for all n >= 1, over the rational numbers. The review text of that
page says that the generating function with A001566(n-1) holds; it is not a Lean theorem there
(read on 2026-12-05; that proof was not compiled here).

How this repository differs: it proves the corrected identity, with A001566(n-1), for every
n >= 1. `Verify.lean` also proves that the printed form fails for n = 1
(`Statements.A264745.PrintedFormFails`); that is the same fact as the earlier result and is not a
compared declaration of this repository.

## Building

Lean 4.35.0 (`lean-toolchain`), Mathlib v4.35.0 (`lake-manifest.json`, revision
56a005855ea17e0b0958f73ec801ae140b0a1679); no other dependency.

    lake exe cache get
    lake build

Axioms of `OeisA264745.row_gf`: `propext`, `Classical.choice`, `Quot.sound`.

## How this was made

The Lean proof was written by AI coding agents directed by the author, James Campbell Ross Stuart Kerr, and compiled
locally. It has not been reviewed by a third party, and no written proof of the statement is an
approved comment of the OEIS entry.

## Feedback

- If you know an earlier statement, proof or formalization of a result here, please [open an issue](https://github.com/QuantQJ/palomar-oeis-a264745/issues/new) with the reference.
- Reports of an error, a gap in a proof, or a statement that does not say what this README claims are welcome the same way.

## Licence

Apache-2.0 (`LICENSE`).

module

import Challenge

/-! Prints, fully elaborated, the definitions and the types of the theorems of `Challenge.lean`.
Run: `lake env lean verification/PrintChallenge.lean`. The two printouts are compared in
`verification/README.md`. -/

set_option pp.all true
#print OeisA264745.A
#print OeisA264745.A001566
#print OeisA264745.rowGF
#check @OeisA264745.row_gf

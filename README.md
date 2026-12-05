# sagan-pf-conjecture-disproof
An explicit 8×8 Toeplitz counterexample to Sagan’s 1992 conjecture on Pólya frequency sequences, with an exact mathematical proof and Lean 4 certificate source.

# Disproof of Sagan’s Pólya Frequency Conjecture

This repository presents an explicit counterexample to Conjecture 6.2
of Bruce E. Sagan (1992), concerning elementary symmetric functions
and Pólya frequency sequences.

## Main Result

For the geometric sequence xᵢ = qⁱ, with n = k = 3, an 8×8
Toeplitz minor has a strictly negative coefficient:

$$
[q^{17}]\det(f_{2+j-i})_{0\leq i,j<8}=-1.
$$

This violates the required coefficientwise nonnegativity and
disproves the full conjecture.

## Proof Method

- Elementary symmetric polynomial specialization
- Hessenberg determinant recurrence
- Exact signed coefficient extraction
- Integer arithmetic verification

The proof requires neither numerical approximation nor an
exhaustive computational search.

## Repository Contents

| File | Description |
|---|---|
| `Sagan_PF_Disproof.pdf` | Complete mathematical proof |
| `Sagan_PF_Disproof.lean` | Lean 4 counterexample certificate source |


## Verification Status

The written proof establishes the explicit counterexample.
The accompanying Lean source implements the exact coefficient
calculation but has not yet been compiler-verified.

Independent mathematical review and historical priority remain
to be established.

## Reference

Bruce E. Sagan, *Log concave sequences of symmetric functions
and analogs of the Jacobi-Trudi determinants*,
Transactions of the American Mathematical Society,
329 (1992), 795–811.

DOI: https://doi.org/10.1090/S0002-9947-1992-1069745-7

## License

Apache License 2.0.


# mo-385398: c(n) values, signs, and v_p(c(n)) table (n = 2..11)

Computed 2026-12-11 evening at Shum's request (Mahler / p-adic projection idea:
check c(n) ≠ 0 prime by prime). Method: exact modular arithmetic in C
(`mo-385398-integersum-mod.c`, Heap's algorithm over S_n, early exit on repeated
diffs), driver `mo-385398-vp-table.py`. integerSum(n) mod p^K gives
v_p(integerSum(n)) exactly when the residue is nonzero; v_p(c(n)) =
v_p(integerSum(n)) − Σ_{k<n} v_p(k!). Exact c(8..11) recovered by CRT over
primes near 10^9 (bound |integerSum(n)| ≤ n!·(2n)^{n(n−1)/2}); divisibility
integerSum(n) = c(n)·∏_{k<n}k! verified. Known values c(2..7) reproduced.

## c(n) exact values and factorisations

- c(2) = 3
- c(3) = 6 = 2·3
- c(4) = 10 = 2·5
- c(5) = −1260 = −2²·3²·5·7
- c(6) = −28224 = −2⁶·3²·7²
- c(7) = −352800 = −2⁵·3²·5²·7²
- c(8) = 114397920 = 2⁵·3⁴·5·7·13·97
- c(9) = 57973449600 = 2⁷·3⁴·5²·11·20333
- c(10) = 31664122063200 = 2⁵·3⁴·5²·11²·4038379
- c(11) = −411269271994944 = −2⁶·3³·11²·181·10867223

## Sign pattern

sign c(n) for n = 2..11: +, +, +, −, −, −, +, +, +, −
Blocks of three: sign = (−1)^{⌊(n−2)/3⌋} fits all data. Predicts
c(12), c(13) negative, c(14), c(15), c(16) positive. Numerical observation,
not a proof; but a period-6 sign structure suggests an underlying
three-term / cube-root-of-unity mechanism. Proving the sign pattern would
imply c(n) ≠ 0.

## v_p(c(n)) table

| n  | p=2 | p=3 | p=5 | p=7 | p=11 | p=13 |
|----|-----|-----|-----|-----|------|------|
| 2  | 0   | 1   | 0   | 0   | 0    | 0    |
| 3  | 1   | 1   | 0   | 0   | 0    | 0    |
| 4  | 1   | 0   | 1   | 0   | 0    | 0    |
| 5  | 2   | 2   | 1   | 1   | 0    | 0    |
| 6  | 6   | 2   | 0   | 2   | 0    | 0    |
| 7  | 5   | 2   | 2   | 2   | 0    | 0    |
| 8  | 5   | 4   | 1   | 1   | 0    | 1    |
| 9  | 7   | 4   | 2   | 0   | 1    | 0    |
| 10 | 5   | 4   | 2   | 0   | 2    | 0    |
| 11 | 6   | 3   | 0   | 0   | 2    | 0    |

For p ∈ {17, 19, 23, 29, 31, 37}: v_p(c(n)) = 0 for all n = 2..11.

## Observations (numerical, not proofs)

- v₃(c(n)) also shows block structure: n=5,6,7 → 2,2,2; n=8,9,10 → 4,4,4;
  n=11 → 3.
- "p > n ⟹ v_p(c(n)) = 0" is FALSE: 13 | c(8), 11 | c(9), c(10), c(11).
  Data is consistent with v_p(c(n)) = 0 for p ≥ 2n (n ≤ 11), but c(n) does
  have large prime factors (97, 20333, 4038379, 181, 10867223), so this
  cannot hold for all large p at fixed n — only specific primes divide.
- Every n ≤ 11 has many prime projections where c(n) is a unit (e.g. p=13
  works for all n ≤ 11 except n=8; p=7 works for n=9,10,11). No single
  small prime works for all n.
- Possible routes suggested by the data: (a) explain the period-6 sign
  pattern / block-of-three structure; (b) compute c(n) mod p for a prime
  p in (n, 2n) via Lucas-type simplification of the binomial-determinant
  form c(n) = Σ_σ sgn σ det[C(d_i(σ), j)].

## Update 2026-12-12: c(12) computed, sign prediction confirmed

c(12) = −18364920680498266368 = −2⁸·3²·13·7621·10979·7328051
(exact via CRT over 12 primes near 10^9, ~23 min; script
`mo-385398-c12.py`, log `mo-385398-c12.log`).
Sign is negative, as predicted by (−1)^{⌊(n−2)/3⌋}; sign sequence
n=2..12: +,+,+,−,−,−,+,+,+,−,−. Next prediction: c(13) negative,
c(14), c(15), c(16) positive. v_p(c(12)): v₂=8, v₃=2, v₅=v₇=v₁₁=0,
v₁₃=1, v_p=0 for p ∈ {17,19,23,29,31,37}. Note v₃(c(12))=2, so the
v₃ block pattern (2,2,2 then 4,4,4) does not continue as cleanly
(n=11 → 3, n=12 → 2); the sign pattern is the cleaner signal so far.

# mo-385398 — indicator (δ) correction sum: structure study

Date: 2026-12-11. Exact integer enumeration, n = 2..7.
Scripts (reproducible): `mo-385398-indicator-compute.py`,
`mo-385398-indicator-probes.py` in this directory. Pure Python integers,
no floating point. All previously known values reproduced exactly
(integerSum(2..5) = 3, 12, 120, −362880; I_r for n=4,5 as in the brief;
c(n) = 3, 6, 10, −1260, −28224, −352800 via integerSum(n) = c(n)·∏_{k<n} k!).

## Setup

Ambient dimension n, σ ∈ S_n, r = σ(0).
d₀ = r+1, d_k = σ(k) − σ(k−1) (k ≥ 1); V(d) = ∏_{i<j} (d_j − d_i);
integerSum(n) = Σ_σ sgn(σ) V(d).
τ = tail permutation (delete first entry, reindex above r down by 1),
e = intDiff(τ) in dimension n−1, δ(x) = 1[x > r].

Corrected shift (Point2.lean §5):
d₁ = e₀ − (r+1) + δ(σ(1)),
d_{k+1} = e_k + δ(σ(k+1)) − δ(σ(k)) (k ≥ 1).

Decomposition d = d̃ + ε, dropping indicator terms into ε:
d̃ = (r+1, e₀−(r+1), e₁, …, e_{n−2}),
ε₀ = 0, ε₁ = δ(σ(1)), ε_{k+1} = δ(σ(k+1)) − δ(σ(k)) ∈ {−1,0,1}.

Per r: I_r = Σ_{σ(0)=r} sgn V(d) (inner sum),
P_r = Σ sgn V(d̃) (polynomial part), C_r = I_r − P_r (indicator correction).
Also V(d̃ + tε) expanded in t with exact integer coefficients, summed
coefficient-wise (t⁰ = P_r; t^k splits correction by #indicator factors).
G(τ) = Σ_r (−1)^r V(d) split into poly/correction parts.

## Numbers

integerSum: n=2: 3; 3: 12; 4: 120; 5: −362880;
**6: −975421440 = −2¹⁴·3⁵·5·7²; 7: −8778792960000 = −2¹⁷·3⁷·5⁴·7²**
(new here; both nonzero, sign negative, matching c(6), c(7) < 0.
Sign pattern of c(n)/integerSum(n), n=2..7: +, +, +, −, −, −.)

| n | I_r | P_r | C_r |
|---|-----|-----|-----|
| 4 | 0, −120, −600, 840 | −12, 48, −300, 840 | 12, −168, −300, 0 |
| 5 | 25920, −8640, −20160, −97920, −262080 | 8640, −1440, −1440, 54720, −262080 | 17280, −7200, −18720, −152640, 0 |
| 6 | 7499520, −41610240, −179262720, 987517440, 378362880, −2127928320 | 20977920, 138240, −29825280, −50664960, 564330240, −2127928320 | −13478400, −41748480, −149437440, 1038182400, −185967360, 0 |
| 7 | −558428774400, 2126418739200, −11395360972800, 18035542425600, −12195206553600, 81740316672000, −86532074496000 | 137081548800, 32049561600, −134120448000, −180452966400, −2888815104000, 22347601920000, −86532074496000 | −695510323200, 2094369177600, −11261240524800, 18215995392000, −9306391449600, 59392714752000, 0 |

Totals: ΣP_r = 576, −201600, −1622972160, −67218729984000 (n=4..7);
ΣC_r = −456, −161280, 647550720, 58439937024000.
Factorisations of ΣP_r, ΣC_r, I_{n−1} contain large prime factors
(e.g. n=6: ΣP_r = −2⁸·3³·5·151·311, ΣC_r = 2⁸·3³·5·41·457;
n=7: ΣC_r = 2¹³·3⁵·5³·7²·4793) — no closed form visible.

## Findings

1. **C_{n−1} = 0 identically** (all n): at r = n−1, δ ≡ 0, so ε ≡ 0 and
   I_{n−1} = P_{n−1} exactly. This is the only r where the correction
   vanishes; it is trivial, not a cancellation.
2. **No cancellation / no sign pattern in C_r.** For r < n−1, |C_r| is the
   same order of magnitude as |P_r| and |I_r|; signs of C_r across r are
   irregular (n=7: −, +, −, +, −, +, 0). The correction is not smaller
   or simpler than the polynomial part.
3. **ε-order expansion does not vanish at low order.** Coefficient sums
   of t¹, t², … are generically nonzero per r and in total (e.g. n=7
   total t¹ coefficient 34639482193920). Top coefficients do vanish
   beyond k_max = 5, 8, 11, 15 for n = 4, 5, 6, 7 (vs deg V = 6, 10, 15,
   21), but no clean formula for k_max was identified and this vanishing
   is at the wrong end to help evaluate the sum.
4. **P_r = (−1)^r Q(r) with Q a polynomial** (a priori deg Q ≤ 2n−3,
   since V(d̃(r,τ)) is polynomial in r and the τ-sum is r-independent).
   Numerically Q has full degree (finite differences never vanish at
   orders ≤ n−1) and irregular signs — no exploitable structure found.
5. **G(τ) = 0 often but uncharacterised:** 6/24 (n=5), 48/120 (n=6),
   419/720 (n=7) of τ give G(τ) = 0; for n ≥ 5 this set is not contained
   in {V(e) = 0}. Gpoly/Gcorr show no proportionality to V(e).
6. integerSum(6), integerSum(7) ≠ 0 — consistent with H1/H2 at k=3,
   but of course not a proof for general k.

## Verdict for H1/H2

The indicator decomposition, at least in this d = d̃ + ε form, does not
reveal a path to H1/H2: the correction sum has no closed form, no sign
regularity, and no cancellation against the polynomial part. The exact
structure that does exist is the antisymmetrisation one already in R1:
V(d) is a polynomial in (σ(0),…,σ(n−1)) of degree n(n−1)/2, its
antisymmetrisation is c(n)·Vandermonde, and
integerSum(n) = c(n)·∏_{k<n} k! (verified n=2..7 above). H1/H2 is
c(n) ≠ 0 for n ≥ 6, i.e. a specific monomial-coefficient sum ≠ 0.
Plausible future directions (not pursued here): coefficient extraction
combinatorics for c(n), or c(n) mod p arguments. Note v₂(c(n)) =
0,1,1,2,6,5 and v₃(c(n)) = 1,1,0,2,2,2 for n=2..7 — no single prime
divides all c(n), n ≥ 5, except 3 dividing c(5),c(6),c(7) (but not c(4)).

These are numerical observations, not proofs.

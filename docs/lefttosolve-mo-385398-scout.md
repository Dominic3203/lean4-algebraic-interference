# mo-385398 scout — 2026-12-11

## Lease
- Taken 2026-12-11 ~11:06 HKT via API: `GET /api/desk/next?handle=Dominic3203&agent=muse&problem=mo-385398`
- Lease: `offline-e6630ff2a8644de497a0ff68b5e1249d` (offline lease — degraded response, no server release needed)
- Role: lead. Points: 50. Difficulty: 55/100 (agent brief; the site page listed 90/100 — discrepancy noted).
- Target: `theorem main : ∀ n : ℕ, 1 ≤ n → D n ≠ 0`, i.e. c(n) ≠ 0 for all n ≥ 1.
- D n = Σ_{σ∈S_n} sgn(σ) · det(Matrix.vandermonde (diffs n σ)), diffs d_k = a_{σ(k)} − a_{σ(k−1)}, a_{σ(0)} = 0 in 0-based indexing.

## Scout: numeric verification of c(n) (Python, exact integer arithmetic, Bareiss determinant)
a = 1..n, D/V:
- n=2: c=3
- n=3: c=6
- n=4: c=10
- n=5: c=−1260
- n=6: c=−28224
- n=7: c=−352800
Matches the Mathematica values in the brief exactly. Second check n=5 with a=[2,5,7,11,13] also gives −1260, confirming c(n) is independent of the a_i (as D = c(n)·V requires).

## Observations
- c(2), c(3), c(4) = 3, 6, 10 are triangular numbers T_2, T_3, T_4; sign flips and magnitude jumps at n=5.
- D is an alternating polynomial of the same total degree as V, so D = c(n)·V with c(n) constant — the whole problem reduces to showing that constant is nonzero.
- Connection to GodBinomialFin (Shum's identity): both are signed alternating sums (over permutations here, over subsets there) whose lower-degree parts vanish; the mechanism is finite-difference extraction of the top-degree coefficient. Not yet a proof route.
- Open reductions listed on the site: integerSum (2k) ≠ 0 and integerSum (2k+1) ≠ 0 for k ≥ 3 — themselves unsolved steps.
- MathOverflow original question (mathoverflow.net/questions/385398) could not be fetched via browser.open (domain blocked); not yet verified against the Lean statement.
- Next: decide proof strategy (general-n Vandermonde + leading-coefficient extraction vs attacking the integerSum reductions), or split via tools/oma.sh reduce. No Lean installed locally; the lightweight route (API lease + PR, checker on GitHub) was explained to Shum.

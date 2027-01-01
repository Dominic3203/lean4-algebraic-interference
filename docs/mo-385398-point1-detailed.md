# Point 1 — detailed write-up (mo-385398, general n route)

Prepared 2026-12-11 ~11:50 HKT, following Shum's 11:45 HKT instruction
(message `626ea0b2-c3ef-4110-8b17-632fab46a58f`): do Point 1 first, do NOT
touch Point 2 yet. Point 2's shift is an application of Point 1, not an
independent problem.

Source statements (from `workspace/research_notes/mo-385398-generalisation-draft.lean`,
2026-12-11 03:37 UTC, statements only, all `sorry`):
`alt_sum_pow_eq_zero`, `alt_sum_pow_eq_prod`, `alt_sum_poly_eq_zero`,
`alt_sum_poly_eq_prod` — alternating sum over `S ⊆ Fin m` of
`(-1)^(m-|S|) * p(∑_{i∈S} xᵢ)`, over ℚ.

## 0. What was checked numerically (this run, exact rational arithmetic)

For m = 2..5, random xᵢ ∈ {1..5}:

- `∑_S (-1)^(m-|S|) (∑_{i∈S} xᵢ)^k = 0` for every k < m. ✓
- `∑_S (-1)^(m-|S|) (∑_{i∈S} xᵢ)^m = m! · ∏ xᵢ`. ✓
  (e.g. m=4: 6144 = 24 · ∏x; m=5: 3840 = 120 · ∏x.)
- The iterated-difference identity below reproduces the alternating sum
  exactly, including for k > m (e.g. m=2, k=3: both give 210;
  m=4, k=5: both give 245760). So the Δ-view and the sum-view are the
  same object, not two different claims.

## 1. Shum's Nebula view: the alternating sum IS an iterated difference

Define `(Δ_x f)(t) = f(t+x) − f(t)`. Then, by induction on m,

    ∑_S (-1)^{m−|S|} f(∑_{i∈S} xᵢ) = (Δ_{x₁} ⋯ Δ_{x_m} f)(0).

Proof sketch (induction step): split the subsets S ⊆ [m] by whether
m ∈ S. The S ∌ m part gives (Δ_{x₁}⋯Δ_{x_{m−1}} f)(0); the S ∋ m part
gives −(Δ_{x₁}⋯Δ_{x_{m−1}} f)(x_m); their difference is exactly one
more Δ, applied at 0. Base case m = 0 is f(0) = f(0).

Consequences (one line each, as Shum stated):

- If deg p < m: one Δ drops the degree by exactly one, so m Δ's kill
  p entirely → the sum is 0. (`alt_sum_poly_eq_zero`)
- If deg p = m: only the x^m term survives m Δ's; every lower term
  dies on the way. The surviving term is m! · (leading coeff) · ∏ xᵢ.
  (`alt_sum_poly_eq_prod`; for p(t) = t^m this is `alt_sum_pow_eq_prod`.)

This is also the finite-first reading Shum wants: a polynomial is the
truncation; the power series (e.g. e^{xy} = Σ (xy)^k/k!) is the limit,
and the same Δ-mechanism governs both.

## 2. Lemma-by-lemma Lean route, in Shum's order

### 2a. `alt_sum_pow_eq_zero` (k < m) — pairing, done after expanding

Shum's instruction: use `Finset.sum_involution` with S ↦ S △ {j}.
One point to get right when writing it in Lean — the j must be chosen
**per monomial, after expanding** `(∑_{i∈S} xᵢ)^k`, not once for the
whole unexpanded sum:

- A single fixed j does NOT cancel the unexpanded terms: if j ∈ S,
  removing j changes `(∑_{i∈S} xᵢ)^k`, so the two paired terms are not
  negatives of each other.
- After expanding into monomials, each monomial has total degree
  k < m, so it misses some variable xⱼ (j depends on the monomial).
  For that monomial, pairing S ↔ S △ {j} flips the sign
  `(-1)^(m−|S|)` and leaves the monomial's value unchanged (xⱼ is not
  in it), so the two sides cancel. The involution S ↦ S △ {j} has no
  fixed point, as required by `Finset.sum_involution`.

Cleanest Lean route (recommended): prove the Δ-identity of §1 by
induction on m first, then the degree-drop fact "Δ_x lowers degree by
one" (a one-line computation on `p = ∑ a_k X^k`), and read off the
vanishing. The pairing argument above is the same proof in
combinatorial language and is the right intuition to keep in a comment.

### 2b. `alt_sum_pow_eq_prod` (k = m)

Expand `(∑_{i∈S} xᵢ)^m`: the only monomial using every variable once
is `m! · ∏ xᵢ` (multinomial coefficient m!/(1!⋯1!)); every other
monomial misses some variable, hence has degree < m in the missing
variable's sense and is killed by `alt_sum_pow_eq_zero` after the same
pairing. Equivalently, via Shum's route: `C(t, m) = (t)_m / m!` and
`(t)_m = t^m + (lower-degree terms)`; the lower terms vanish by 2a,
leaving `m! · ∏ xᵢ`. Either way, this lemma is a corollary of 2a plus
one expansion — it needs no new idea.

### 2c. `alt_sum_poly_eq_zero` / `alt_sum_poly_eq_prod`

Write `p(t) = ∑_k a_k t^k` (`Polynomial.as_sum` / `p.as_sum_range`).
By linearity the alternating sum pulls inside the finite sum over k:

- k < m: each term vanishes by 2a → total 0.
- k = m: the single term contributes `a_m · m! · ∏ xᵢ` by 2b, and
  `a_m` is `p.leadingCoeff` when `natDegree p = m`. All k < m terms
  vanish as above.

No `Perm`, no `Fin`, no `integerSum` anywhere in this section — that
is the point: Point 1 is standalone, compiles fast, and can be checked
on its own before anything else is touched.

## 3. How Point 1 unlocks Point 2's shift (for later — NOT to be done now)

Shum's argument, recorded here so the later step is ready when he says so:

- In the `σ 0 = r` split, the shifted diffs are `d₁ = e₀ − (r+1)`,
  `dₖ = e_{k−1}` (k ≥ 2), where e are the `intDiff` values of the tail
  permutation τ in dimension n−1.
- View the Vandermonde product `∏_{i<j} (dⱼ − dᵢ)` as a polynomial in
  d₁ of degree n−1. Its `d₁^{n−1}` coefficient is exactly the
  `integerSum (n−1)` shape; the lower powers `d₁^k`, k < n−1, vanish
  when summed over r — that sum is precisely the Point 1 shape
  `∑ (-1)^… (…)^k = 0`.
- So the shift stops being an obstacle and becomes an application of
  §2c. The τ definition should use Mathlib's `Fin.succAbove` /
  `Fin.predAbove` (`τ(i) = predAbove_r (σ(i+1))`), not a hand-written
  `if`-based "subtract 1"; `predAbove_r` is already the bijection
  `Fin n \ {r} ≃ Fin (n−1)`, so τ is automatically a permutation, and
  `sgn σ = (−1)^r · sgn τ` is just counting the r inversions
  `0..r−1` sitting to the right of r.

Per Shum's instruction, none of Point 2 (τ definition, the split, the
shift) has been written or changed in this run.

## 4. Status / handover

- The statement file `workspace/research_notes/mo-385398-generalisation-draft.lean`
  is unchanged; this note is the detailed proof content to port into it.
- A Lean project `workspace/point1/` (Mathlib v4.36.0, `leanprover/lean4:v4.36.0`)
  was being scaffolded separately at 03:47 UTC (`lake new point1 math`,
  Mathlib clone in progress at the time of writing). Do NOT re-scaffold
  or run a competing `lake build` against it; port these four lemmas
  into that project once its setup finishes, then compile the Point 1
  file on its own (no `sorry`, no `Perm`/`Fin`/`integerSum` needed).
- Remaining unknowns: none for the mathematics (§0 verifies it); the
  only open item is the Lean formalisation itself (involution bookkeeping
  in 2a, `Polynomial.as_sum` API names in 2c) — both are mechanical,
  not mathematical.

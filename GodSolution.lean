module

public import Mathlib.Tactic
public import Mathlib.Data.Nat.Choose.Vandermonde
public import Mathlib.Data.Finset.Powerset

/-!
# Solution: God's Binomial Identity (finite form)

對應 GodChallenge.lean 嘅 `product_eq_sum_binomial_fin` 同
`vectorInterference_eq_prod`，型別完全一致。
來源：Dominic Shum god.lean（gist d5743df2e7b257e2aea5cc746ea206a3）
前半，MonotoneErrorBound 自訂公理段唔入封裝。證明以 Finset induction
重寫以配合現行 Mathlib API，陳述同原 god.lean 一致。
-/

open Finset

public theorem vandermonde_diff (A B k : ℕ) : (Nat.choose (A + B) k : ℤ) - (Nat.choose A k : ℤ) =
    ∑ j ∈ range k, (Nat.choose A j : ℤ) * (Nat.choose B (k - j) : ℤ) := by
  have h : (Nat.choose (A + B) k : ℤ) =
      ∑ j ∈ range (k + 1), (Nat.choose A j : ℤ) * (Nat.choose B (k - j) : ℤ) := by
    rw [Nat.add_choose_eq, Finset.Nat.sum_antidiagonal_eq_sum_range_succ
      (fun i j => Nat.choose A i * Nat.choose B j) k]
    push_cast
    rfl
  rw [h, Finset.sum_range_succ]
  simp

private theorem strong_finset {ι : Type*} [DecidableEq ι] (s : Finset ι) (x : ι → ℕ) :
    ((∏ i ∈ s, (x i : ℤ)) = ∑ T ∈ powerset s,
      (-1 : ℤ)^(s.card - T.card) * (Nat.choose (∑ i ∈ T, x i) s.card : ℤ))
  ∧ (∀ k, k < s.card → (∑ T ∈ powerset s,
      (-1 : ℤ)^(s.card - T.card) * (Nat.choose (∑ i ∈ T, x i) k : ℤ)) = 0) := by
  induction s using Finset.induction with
  | empty => simp
  | insert a s ha ih =>
    obtain ⟨ih_prod, ih_zero⟩ := ih
    -- key recurrence for the alternating sum
    have hF : ∀ k, (∑ T ∈ powerset (insert a s),
          (-1 : ℤ)^((insert a s).card - T.card) * (Nat.choose (∑ i ∈ T, x i) k : ℤ))
        = ∑ j ∈ range k, (Nat.choose (x a) (k - j) : ℤ) *
          (∑ T ∈ powerset s, (-1 : ℤ)^(s.card - T.card) *
            (Nat.choose (∑ i ∈ T, x i) j : ℤ)) := by
      intro k
      have hcard : (insert a s).card = s.card + 1 := Finset.card_insert_of_notMem ha
      have hdisj : Disjoint (powerset s) ((powerset s).image (insert a)) := by
        rw [Finset.disjoint_left]
        intro T hT hT'
        obtain ⟨U, hU, rfl⟩ := Finset.mem_image.mp hT'
        have hsub : insert a U ⊆ s := Finset.mem_powerset.mp hT
        exact ha (hsub (Finset.mem_insert_self a U))
      have hinj : Set.InjOn (insert a) (powerset s : Set (Finset ι)) := by
        intro T hT U hU h
        simp only [Finset.coe_powerset] at hT hU
        have haT : a ∉ T := fun h' => ha (hT h')
        have haU : a ∉ U := fun h' => ha (hU h')
        have := congrArg (Finset.erase · a) h
        simpa [Finset.erase_insert haT, Finset.erase_insert haU] using this
      rw [Finset.powerset_insert, Finset.sum_union hdisj,
        Finset.sum_image (fun T hT U hU h => hinj (by simpa using hT) (by simpa using hU) h)]
      have hterm : ∀ T ∈ powerset s,
          (-1 : ℤ)^((insert a s).card - T.card) * (Nat.choose (∑ i ∈ T, x i) k : ℤ)
          + (-1 : ℤ)^((insert a s).card - (insert a T).card) *
            (Nat.choose (∑ i ∈ insert a T, x i) k : ℤ)
          = (-1 : ℤ)^(s.card - T.card) *
            ((Nat.choose ((∑ i ∈ T, x i) + x a) k : ℤ) -
              (Nat.choose (∑ i ∈ T, x i) k : ℤ)) := by
        intro T hT
        have hsub : T ⊆ s := Finset.mem_powerset.mp hT
        have haT : a ∉ T := fun h' => ha (hsub h')
        have hcardT : T.card ≤ s.card := Finset.card_le_card hsub
        rw [hcard, Finset.card_insert_of_notMem haT, Finset.sum_insert haT]
        have e1 : s.card + 1 - T.card = (s.card - T.card) + 1 := by omega
        have e2 : s.card + 1 - (T.card + 1) = s.card - T.card := by omega
        rw [e1, e2, pow_succ]
        ring
      rw [← Finset.sum_add_distrib, Finset.sum_congr rfl hterm]
      simp_rw [vandermonde_diff, Finset.mul_sum]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl (fun j _ => ?_)
      refine Finset.sum_congr rfl (fun T _ => ?_)
      ring
    constructor
    · rw [hF (insert a s).card]
      have hcard : (insert a s).card = s.card + 1 := Finset.card_insert_of_notMem ha
      rw [hcard, Finset.sum_range_succ]
      have hzero : ∑ j ∈ range s.card, (Nat.choose (x a) (s.card + 1 - j) : ℤ) *
          (∑ T ∈ powerset s, (-1 : ℤ)^(s.card - T.card) *
            (Nat.choose (∑ i ∈ T, x i) j : ℤ)) = 0 := by
        refine Finset.sum_eq_zero (fun j hj => ?_)
        rw [ih_zero j (Finset.mem_range.mp hj), mul_zero]
      rw [hzero, zero_add]
      have hlast : (Nat.choose (x a) (s.card + 1 - s.card) : ℤ) = (x a : ℤ) := by
        have : s.card + 1 - s.card = 1 := by omega
        rw [this, Nat.choose_one_right]
      rw [hlast, ← ih_prod, Finset.prod_insert ha]
    · intro k hk
      rw [hF k]
      refine Finset.sum_eq_zero (fun j hj => ?_)
      have hjk : j < k := Finset.mem_range.mp hj
      have hcard : (insert a s).card = s.card + 1 := Finset.card_insert_of_notMem ha
      have hjcard : j < s.card := by omega
      rw [ih_zero j hjcard, mul_zero]

public theorem product_eq_sum_binomial_fin (m : ℕ) (x : Fin m → ℕ) :
    (∏ i : Fin m, (x i : ℤ)) = ∑ S ∈ powerset (univ : Finset (Fin m)),
      (-1 : ℤ)^(m - S.card) * (Nat.choose (∑ i ∈ S, x i) m : ℤ) := by
  have h := (strong_finset (univ : Finset (Fin m)) x).1
  simpa using h

public def partZero (n : ℕ) : Finset (Finset (Fin (n + 1))) :=
  Finset.powerset (Finset.image Fin.castSucc (Finset.univ : Finset (Fin n)))

public def partOne (n : ℕ) : Finset (Finset (Fin (n + 1))) :=
  (partZero n).image (λ s => insert (Fin.last n) s)

public theorem partZero_disjoint_partOne (n : ℕ) : Disjoint (partZero n) (partOne n) := by
  rw [partOne]
  refine Finset.disjoint_left.mpr (λ x hx hx' => ?_)
  rcases Finset.mem_image.mp hx' with ⟨y, hy, rfl⟩
  have hsub : insert (Fin.last n) y ⊆ Finset.image Fin.castSucc (Finset.univ : Finset (Fin n)) :=
    Finset.mem_powerset.mp hx
  have hlast : Fin.last n ∈ insert (Fin.last n) y := Finset.mem_insert_self _ _
  rcases Finset.mem_image.mp (hsub hlast) with ⟨i, _, hi⟩
  exact Fin.castSucc_ne_last i hi

public theorem powerset_univ_eq_union (n : ℕ) :
    (Finset.powerset (Finset.univ : Finset (Fin (n + 1)))) = partZero n ∪ partOne n := by
  have huniv_eq : (Finset.univ : Finset (Fin (n+1))) =
      insert (Fin.last n) (Finset.image Fin.castSucc (Finset.univ : Finset (Fin n))) := by
    ext i
    simp only [Finset.mem_univ, Finset.mem_insert, Finset.mem_image, true_and, true_iff]
    by_cases hi : i = Fin.last n
    · exact Or.inl hi
    · obtain ⟨j, hj⟩ := Fin.exists_castSucc_eq.mpr hi
      exact Or.inr ⟨j, hj⟩
  rw [huniv_eq, Finset.powerset_insert]
  rfl

public def serialAIU_finset {m : ℕ} (x : Fin m → ℕ) (s : Finset (Finset (Fin m))) : ℤ :=
  ∑ S ∈ s, ((-1 : ℤ)^(m - S.card)) * (Nat.choose (∑ i ∈ S, x i) m : ℤ)

public theorem serialAIU_finset_eq_prod {m : ℕ} (x : Fin m → ℕ) :
    serialAIU_finset x (powerset (univ : Finset (Fin m))) = ∏ i : Fin m, (x i : ℤ) := by
  rw [serialAIU_finset, product_eq_sum_binomial_fin]

public theorem vectorInterference_eq_prod (n : ℕ) (x : Fin (n+1) → ℕ) :
    serialAIU_finset x (partZero n) + serialAIU_finset x (partOne n) = ∏ i : Fin (n+1), (x i : ℤ) := by
  rw [← serialAIU_finset_eq_prod x, powerset_univ_eq_union n]
  unfold serialAIU_finset
  rw [Finset.sum_union (partZero_disjoint_partOne n)]

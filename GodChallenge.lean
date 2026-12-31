module

public import Mathlib.Tactic
public import Mathlib.Data.Nat.Choose.Vandermonde
public import Mathlib.Data.Finset.Powerset

/-!
# Challenge: God's Binomial Identity (finite form)

定義對應（俾人類數學家審閱）：
- `x : Fin m → ℕ` 係 m 個自然數；左邊 `∏ i, (x i : ℤ)` 係佢哋嘅乘積。
- 右邊遍歷 `Fin m` 全部子集 S，每項係交替符號
  `(-1)^(m - |S|)` 乘二項式系數 `C(∑ i ∈ S, x i, m)`：
  子集元素和揀 m，符號由子集大小決定。核心機制係抵消：
  低次項喺交替和入面互相抵消，只剩乘積本身。
- `partZero n` / `partOne n` 將 `Fin (n+1)` 嘅子集按含唔含
  最後一個座標 `Fin.last n` 分成兩半；`serialAIU_finset x s`
  係交替和限制喺子集族 s 上面嘅部分和。第二條定理話：
  兩半部分和相加等於全部乘積——分割之後抵消仍然完整。
- 範圍邊界：只包有限自然數版恆等式同分割版；唔包
  MonotoneErrorBound 誤差界（嗰段企喺四條自訂硬件公理上面，
  唔入呢個封裝）、唔包實數/極限推廣。
- 來源：Dominic Shum, Algebraic Interference preprint
  (Zenodo 24622404, DOI 10.5281/zenodo.24622404) 同 god.lean。
-/

open Finset

/-- 子集族：`Fin (n+1)` 入面唔含最後座標嘅子集。 -/
public def partZero (n : ℕ) : Finset (Finset (Fin (n + 1))) :=
  Finset.powerset (Finset.image Fin.castSucc (Finset.univ : Finset (Fin n)))

/-- 子集族：`Fin (n+1)` 入面含最後座標嘅子集。 -/
public def partOne (n : ℕ) : Finset (Finset (Fin (n + 1))) :=
  (partZero n).image (λ s => insert (Fin.last n) s)

/-- 交替和限制喺子集族 `s` 上面嘅部分和。 -/
public def serialAIU_finset {m : ℕ} (x : Fin m → ℕ) (s : Finset (Finset (Fin m))) : ℤ :=
  ∑ S ∈ s, ((-1 : ℤ)^(m - S.card)) * (Nat.choose (∑ i ∈ S, x i) m : ℤ)

/-- 主恆等式（God's Binomial Identity 有限版）：
    m 個自然數嘅乘積等於全部子集嘅交替二項式和。 -/
public theorem product_eq_sum_binomial_fin (m : ℕ) (x : Fin m → ℕ) :
    (∏ i : Fin m, (x i : ℤ)) = ∑ S ∈ powerset (univ : Finset (Fin m)),
      (-1 : ℤ)^(m - S.card) * (Nat.choose (∑ i ∈ S, x i) m : ℤ) := by
  sorry

/-- 分割抵消版：按含唔含最後座標分兩半，兩半部分和相加
    等於全部乘積。 -/
public theorem vectorInterference_eq_prod (n : ℕ) (x : Fin (n+1) → ℕ) :
    serialAIU_finset x (partZero n) + serialAIU_finset x (partOne n) =
      ∏ i : Fin (n+1), (x i : ℤ) := by
  sorry

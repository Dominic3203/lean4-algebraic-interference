module

/-
  TriangleMaxCut.lean — 最大分割三角形挫折上限（第一粒蛋）

  級別：黃色（活文件，等孵化；唔係定稿，唔升紅色）。
  日期：2026-12-30。形式化自動化第一項（Shum 2026-12-30 授權）。

  陳述對應原意（同「編譯通過」分開兩格，唔互相代替）：
  - 三角形三個頂點賦值 a、b、c，每個 ∈ {+1, -1}
    （寫成 `a = 1 ∨ a = -1` 等）。
  - 三條邊係 (a,b)、(b,c)、(c,a)；一條邊「異號」即兩端符號相反。
    對 ±1 賦值，異號等價於兩端唔相等，亦等價於乘積 = -1
    （`cutEdge_eq_one_iff` 鎖住呢個對應）。
  - 割值 `triangleCut a b c` 係三條邊入面異號邊嘅數目。
  - 主定理 `triangle_max_cut_eq_two`：任何 ±1 賦值割值 ≤ 2，
    而且 2 可以達到（例如 a = b = 1、c = -1），即最大割值 = 2。
  - 推論 `triangle_not_all_edges_cut`：三條邊唔可以同時異號
    （挫折：三角形唔係二分圖）。

  未證明／唔喺範圍：一般圖最大割、奇環、加權版本，一律未做。

  依賴：只用 Lean core，唔 import Mathlib，方便獨立編譯核查。
-/

/-- 一條邊嘅割貢獻：兩端唔相等（對 ±1 賦值即異號）計 1，否則計 0。 -/
def cutEdge (x y : Int) : Nat :=
  if x ≠ y then 1 else 0

/-- 三角形割值：三條邊 (a,b)、(b,c)、(c,a) 入面異號邊嘅數目。 -/
def triangleCut (a b c : Int) : Nat :=
  cutEdge a b + cutEdge b c + cutEdge c a

/-- 對應鎖：對 ±1 賦值，一條邊計入割值（異號）
    當且僅當兩端乘積 = -1。 -/
theorem cutEdge_eq_one_iff (x y : Int)
    (hx : x = 1 ∨ x = -1) (hy : y = 1 ∨ y = -1) :
    cutEdge x y = 1 ↔ x * y = -1 := by
  cases hx <;> cases hy <;> simp_all [cutEdge]

/-- 上限：三角形三個頂點任意 ±1 賦值，三條邊最多兩條異號，
    即割值 ≤ 2。八種賦值逐一核查。 -/
theorem triangle_cut_le_two (a b c : Int)
    (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1) (hc : c = 1 ∨ c = -1) :
    triangleCut a b c ≤ 2 := by
  cases ha <;> cases hb <;> cases hc <;> simp_all [triangleCut, cutEdge]

/-- 達到：割值 2 可以達到，例如 a = b = 1、c = -1
    （邊 (b,c)、(c,a) 異號，邊 (a,b) 同號）。 -/
theorem triangle_cut_two_attainable :
    ∃ a b c : Int,
      (a = 1 ∨ a = -1) ∧ (b = 1 ∨ b = -1) ∧ (c = 1 ∨ c = -1) ∧
        triangleCut a b c = 2 :=
  ⟨1, 1, -1, Or.inl rfl, Or.inl rfl, Or.inr rfl, by decide⟩

/-- 主定理：最大分割三角形挫折上限係 2——
    任何 ±1 賦值割值 ≤ 2，而且有賦值達到 2。 -/
theorem triangle_max_cut_eq_two :
    (∀ a b c : Int,
      (a = 1 ∨ a = -1) → (b = 1 ∨ b = -1) → (c = 1 ∨ c = -1) →
        triangleCut a b c ≤ 2) ∧
    (∃ a b c : Int,
      (a = 1 ∨ a = -1) ∧ (b = 1 ∨ b = -1) ∧ (c = 1 ∨ c = -1) ∧
        triangleCut a b c = 2) :=
  ⟨triangle_cut_le_two, triangle_cut_two_attainable⟩

/-- 推論（挫折）：三條邊唔可以同時異號。 -/
theorem triangle_not_all_edges_cut (a b c : Int)
    (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1) (hc : c = 1 ∨ c = -1) :
    ¬ (a ≠ b ∧ b ≠ c ∧ c ≠ a) := by
  intro h
  have hle := triangle_cut_le_two a b c ha hb hc
  have hcut : triangleCut a b c = 3 := by
    simp [triangleCut, cutEdge, h.1, h.2.1, h.2.2]
  omega

-- 公理核查：只應出現標準三個（propext、Classical.choice、Quot.sound）
-- 嘅子集，唔應有未完成證明或自訂公理。
#print axioms cutEdge_eq_one_iff
#print axioms triangle_cut_le_two
#print axioms triangle_cut_two_attainable
#print axioms triangle_max_cut_eq_two
#print axioms triangle_not_all_edges_cut

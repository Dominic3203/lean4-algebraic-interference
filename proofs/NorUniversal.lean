module

/-
  NOR 萬用閘（黃色活文件，唔係定稿）

  形式化第二粒蛋（Shum 2026-12-30 揀定）。
  萬用刀定稿第二層嘅硬件事實：只靠 NOR 一種閘，
  砌得出 NOT、AND、OR 全部邏輯。
  NOR 係原點探測器：輸出為高，當且唯當所有輸入都係低——
  除咗全零嗰個輸入組合，其餘全部「抵消」成低，
  同 C(0,0) = 1 同一形狀（結構對照，唔係定理）。

  陳述對應：nor a b := !(a || b)，a、b : Bool。
  未證明：任意布爾函數都可由 NOR 組合生成（萬用性完整版）、
  SR 鎖存器記憶、位址解碼。
-/

/-- NOR 閘：輸出為高，當且唯當所有輸入都係低。 -/
def nor (a b : Bool) : Bool := !(a || b)

/-- 原點探測器：nor a b = true ↔ a = false ∧ b = false。
    只有原點唔被消去，而且俾出肯定嘅一。 -/
theorem nor_eq_true_iff (a b : Bool) :
    nor a b = true ↔ a = false ∧ b = false := by
  cases a <;> cases b <;> simp [nor]

/-- NOT 由 NOR 砌出：兩個輸入駁埋一齊。 -/
theorem nor_not (a : Bool) : nor a a = !a := by
  cases a <;> rfl

/-- AND 由 NOR 砌出：先各自 NOT，再 NOR。 -/
theorem nor_and (a b : Bool) : nor (nor a a) (nor b b) = (a && b) := by
  cases a <;> cases b <;> rfl

/-- OR 由 NOR 砌出：NOR 之後再 NOT（駁埋一齊）。 -/
theorem nor_or (a b : Bool) : nor (nor a b) (nor a b) = (a || b) := by
  cases a <;> cases b <;> rfl

#print axioms nor_eq_true_iff
#print axioms nor_not
#print axioms nor_and
#print axioms nor_or

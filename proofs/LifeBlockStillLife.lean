module

/-
  生命遊戲靜物：2×2 方塊（黃色候選，唔係定稿）

  形式化第四粒蛋候選（2026-12-31 晨早備好，等 Shum 拍板先提交）。
  「抵消嘅四個實例」第二格——生命遊戲運算抵消——嘅種子：
  方塊入面每一格恰有三個活鄰居，存活；
  方塊外面冇一格恰有三個活鄰居，唔會誕生。
  行一刻，形狀原封不動：不動點。
  同 C(0,0) = 1 唔被抵消同一形狀（結構對照，唔係定理）。

  陳述對應：格係 ℤ × ℤ 無限格（唔係有限棋盤、唔係環面）；
  配置係 Int → Int → Bool；鄰居係八個相鄰格（Moore 鄰域）；
  規則係 Conway 標準 B3/S23：活格有 2 或 3 個活鄰居存活，
  死格恰有 3 個活鄰居誕生，其餘死。
  方塊係 (0,0)、(0,1)、(1,0)、(1,1) 四格。

  未證明：其他靜物（蜂巢、船、麵包）、振盪器、滑翔機；
  一般配置嘅命運（不可判定嗰格）；未喺 repo lean-toolchain
  環境重編（只用 Lean core 語法）。
-/

/-- 配置：每個整數格點活定死。 -/
abbrev Config := Int → Int → Bool

/-- 活鄰居數目：八個相鄰格逐格數。 -/
def neighbourCount (c : Config) (x y : Int) : Nat :=
  (if c (x - 1) (y - 1) then 1 else 0) +
  (if c (x - 1) y then 1 else 0) +
  (if c (x - 1) (y + 1) then 1 else 0) +
  (if c x (y - 1) then 1 else 0) +
  (if c x (y + 1) then 1 else 0) +
  (if c (x + 1) (y - 1) then 1 else 0) +
  (if c (x + 1) y then 1 else 0) +
  (if c (x + 1) (y + 1) then 1 else 0)

/-- Conway 規則 B3/S23 行一刻。 -/
def step (c : Config) : Config := fun x y =>
  let n := neighbourCount c x y
  if c x y then (n == 2 || n == 3) else (n == 3)

/-- 2×2 方塊：(0,0)、(0,1)、(1,0)、(1,1)。 -/
def block : Config := fun x y =>
  decide ((x = 0 ∨ x = 1) ∧ (y = 0 ∨ y = 1))


/-- 遠軸移位事實：t 離開 {-1,0,1,2}，t-1、t、t+1 都唔入 {0,1}。 -/
theorem far_shift {t : Int} (h : t ≠ -1 ∧ t ≠ 0 ∧ t ≠ 1 ∧ t ≠ 2) :
    ¬(t - 1 = 0 ∨ t - 1 = 1) ∧ ¬(t = 0 ∨ t = 1) ∧ ¬(t + 1 = 0 ∨ t + 1 = 1) := by
  omega

/-- 方塊係靜物：行一刻，原封不動。
    證明分工：近格（x、y ∈ {-1,0,1,2}）逐格驗算；
    遠格至少一軸離開 {-1,0,1,2}，八個鄰居全部唔喺方塊，
    鄰居數係零，死格唔誕生。 -/
theorem block_still_life : step block = block := by
  funext x y
  by_cases hx : x = -1 ∨ x = 0 ∨ x = 1 ∨ x = 2
  · by_cases hy : y = -1 ∨ y = 0 ∨ y = 1 ∨ y = 2
    · rcases hx with rfl | rfl | rfl | rfl <;>
        rcases hy with rfl | rfl | rfl | rfl <;> rfl
    · have hy' : y ≠ -1 ∧ y ≠ 0 ∧ y ≠ 1 ∧ y ≠ 2 := by
        refine ⟨?_, ?_, ?_, ?_⟩ <;> intro h <;> exact hy (by omega)
      simp [step, neighbourCount, block, (far_shift hy').1, (far_shift hy').2.1, (far_shift hy').2.2]
  · have hx' : x ≠ -1 ∧ x ≠ 0 ∧ x ≠ 1 ∧ x ≠ 2 := by
      refine ⟨?_, ?_, ?_, ?_⟩ <;> intro h <;> exact hx (by omega)
    by_cases hy : y = -1 ∨ y = 0 ∨ y = 1 ∨ y = 2
    · simp [step, neighbourCount, block, (far_shift hx').1, (far_shift hx').2.1, (far_shift hx').2.2]
    · have hy' : y ≠ -1 ∧ y ≠ 0 ∧ y ≠ 1 ∧ y ≠ 2 := by
        refine ⟨?_, ?_, ?_, ?_⟩ <;> intro h <;> exact hy (by omega)
      simp [step, neighbourCount, block, (far_shift hx').1, (far_shift hx').2.1, (far_shift hx').2.2]

#print axioms block_still_life

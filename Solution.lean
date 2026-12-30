module

/-!
# Solution: Odd Cycle Maximum Cut

對應 Challenge.lean 嘅 `odd_cycle_max_cut`，型別完全一致。
完整證明，只用 Lean core，唔 import Mathlib。
來源：proofs/OddCycleMaxCut.lean（晶晶自動形式化，2026-12-30，
Shum 授權提交；黃色活文件，唔係定稿）。
-/


/-- 由 `prev` 開始行過清單，數相鄰唔相等（異號）嘅次數。 -/
public def transitionsFrom : Bool → List Bool → Nat
  | _, [] => 0
  | prev, x :: xs => (if prev != x then 1 else 0) + transitionsFrom x xs

/-- 清單最後一個元素；空清單用預設值 `d`。 -/
public def lastOr : Bool → List Bool → Bool
  | d, [] => d
  | _, x :: xs => lastOr x xs

/-- 圈割值：相鄰異號邊數，加埋最後頂點返第一頂點嗰條邊
    （異號先計 1）。空清單（無頂點）割值 0。 -/
public def cycleCut : List Bool → Nat
  | [] => 0
  | x :: xs => transitionsFrom x xs + (if lastOr x xs != x then 1 else 0)

/-- 奇偶性鎖：由 `prev` 行到清單尾，異號次數嘅奇偶
    由起點同終點係咪相等決定——相等則偶數，唔相等則奇數。 -/
public theorem transitionsFrom_parity (prev : Bool) (l : List Bool) :
    transitionsFrom prev l % 2 = (if prev = lastOr prev l then 0 else 1) := by
  induction l generalizing prev with
  | nil => simp [transitionsFrom, lastOr]
  | cons x xs ih =>
    have h := ih (prev := x)
    cases hlast : lastOr x xs <;> cases prev <;> cases x <;>
      simp_all [transitionsFrom, lastOr] <;> omega

/-- 異號次數唔會多過行過嘅頂點數。 -/
public theorem transitionsFrom_le_length (prev : Bool) (l : List Bool) :
    transitionsFrom prev l ≤ l.length := by
  induction l generalizing prev with
  | nil => simp [transitionsFrom]
  | cons x xs ih =>
    have h := ih (prev := x)
    simp only [transitionsFrom, List.length_cons]
    split <;> omega

/-- 繞圈返原點：圈割值必然係偶數。 -/
public theorem cycleCut_even (l : List Bool) : cycleCut l % 2 = 0 := by
  cases l with
  | nil => rfl
  | cons x xs =>
    have h := transitionsFrom_parity x xs
    cases hlast : lastOr x xs <;> cases x <;>
      simp_all [cycleCut] <;> omega

/-- 圈割值唔會多過頂點數。 -/
public theorem cycleCut_le_length (l : List Bool) : cycleCut l ≤ l.length := by
  cases l with
  | nil => simp [cycleCut]
  | cons x xs =>
    have h := transitionsFrom_le_length x xs
    simp only [cycleCut, List.length_cons]
    split <;> omega

/-- 上限：奇數圈任何賦值割值 ≤ n - 1
    （割值偶數、≤ n、n 奇數，三格夾出上限）。 -/
public theorem odd_cycle_cut_le (l : List Bool) (hodd : l.length % 2 = 1) :
    cycleCut l ≤ l.length - 1 := by
  have heven := cycleCut_even l
  have hle := cycleCut_le_length l
  omega

/-- 交替賦值列：長度 2m+1，true、false 交替，首尾都係 true，
    只喺繞圈嗰條邊挫折。遞歸每次喺前面加一對 true、false。 -/
public def altOdd : Nat → List Bool
  | 0 => [true]
  | m + 1 => true :: false :: altOdd m

public theorem altOdd_length (m : Nat) : (altOdd m).length = 2 * m + 1 := by
  induction m with
  | zero => rfl
  | succ m ih => simp [altOdd, ih]; omega

/-- 交替列最後一個頂點係 true（預設值唔影響）。 -/
public theorem altOdd_lastOr (d : Bool) (m : Nat) : lastOr d (altOdd m) = true := by
  induction m generalizing d with
  | zero => rfl
  | succ m ih => exact ih (d := false)

/-- 交替列割值恰好係 2m = (2m+1) - 1。 -/
public theorem altOdd_cycleCut (m : Nat) : cycleCut (altOdd m) = 2 * m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    have hhead : ∃ xs, altOdd m = true :: xs := by
      cases m with
      | zero => exact ⟨[], rfl⟩
      | succ k => exact ⟨false :: altOdd k, rfl⟩
    obtain ⟨xs, hxs⟩ := hhead
    have hlast : lastOr true xs = true := by
      have h := altOdd_lastOr true m
      rw [hxs] at h
      exact h
    have hih : transitionsFrom true xs = 2 * m := by
      rw [hxs] at ih
      simp [cycleCut, hlast] at ih
      omega
    show cycleCut (true :: false :: altOdd m) = 2 * (m + 1)
    rw [hxs]
    simp [cycleCut, transitionsFrom, lastOr, hlast, hih]
    omega

/-- 主定理：奇圈最大割值 = n - 1。 -/
public theorem odd_cycle_max_cut (m : Nat) :
    (∀ l : List Bool, l.length = 2 * m + 1 → cycleCut l ≤ 2 * m) ∧
    (∃ l : List Bool, l.length = 2 * m + 1 ∧ cycleCut l = 2 * m) := by
  constructor
  · intro l hl
    have h := odd_cycle_cut_le l (by omega)
    omega
  · exact ⟨altOdd m, altOdd_length m, altOdd_cycleCut m⟩

#print axioms odd_cycle_max_cut

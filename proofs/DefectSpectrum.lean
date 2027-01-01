/-!
# Defect spectrum, first brick

If the defect `f (a + b) - f a - f b` is bounded by `C` in absolute value,
then `f` grows at most linearly.  Contrapositive: superlinear growth forces
unbounded defect.  Degree one is the only cell whose defect can be
quotiented away (Eudoxus reals); higher cells keep their defect as the
answer (e.g. `T (a+b) - T a - T b = a * b`).

Core Lean only, no Mathlib import: absolute value is spelled out as a
two-sided bound.
-/

/-- Two-sided bound: `|x| ≤ C` without Mathlib notation. -/
def AbsLe (x C : Int) : Prop := -C ≤ x ∧ x ≤ C

theorem absLe_add {x y C D : Int} (hx : AbsLe x C) (hy : AbsLe y D) :
    AbsLe (x + y) (C + D) :=
  ⟨by obtain ⟨h1,h2⟩ := hx; obtain ⟨h3,h4⟩ := hy; omega,
   by obtain ⟨h1,h2⟩ := hx; obtain ⟨h3,h4⟩ := hy; omega⟩

theorem defect_bounded_linear_growth
    (f : Nat → Int) (C : Int)
    (hC : ∀ a b : Nat, AbsLe (f (a + b) - f a - f b) C) :
    ∀ n : Nat, 1 ≤ n → AbsLe (f n - (n : Int) * f 1) (((n : Int) - 1) * C) := by
  intro n hn
  induction n with
  | zero => omega
  | succ k ih =>
    by_cases hk : k = 0
    · subst hk
      constructor <;> simp
    · have hk1 : 1 ≤ k := Nat.one_le_iff_ne_zero.mpr hk
      have ih' := ih hk1
      have step := hC k 1
      have hcast : ((k + 1 : Nat) : Int) = (k : Int) + 1 := by simp
      rw [hcast]
      have key : f (k + 1) - ((k : Int) + 1) * f 1
          = (f k - (k : Int) * f 1) + (f (k + 1) - f k - f 1) := by
        rw [Int.add_mul, Int.one_mul]; omega
      rw [key]
      have hbound : ((k : Int) + 1 - 1) * C = ((k : Int) - 1) * C + C := by
        have : ((k : Int) + 1 - 1) = (k : Int) := by omega
        rw [this, Int.sub_mul, Int.one_mul]; omega
      rw [hbound]
      exact absLe_add ih' step

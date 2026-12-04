import Mathlib

/-!
# Newton's contributions: negligibility, a non-Archimedean order, two omegas

Compile (from /workspace/russell-lean-check, Lean 4.34.1 + Mathlib v4.34.1):

    lake env lean /workspace/newton-leibniz-infinitesimals/Infinitesimals.lean
-/

open Hyperreal ArchimedeanClass
open scoped Hyperreal

namespace NewtonInfinitesimals

/-! ### Vocabulary (Mathlib's own, via Archimedean classes) -/

/-- `x` is infinitesimal iff its Archimedean class lies above that of `1`. -/
def Infinitesimal (x : ℝ*) : Prop := 0 < mk x

/-- The elementary reading: an infinitesimal is below every positive real in absolute value. -/
theorem Infinitesimal.abs_lt_real {x : ℝ*} (hx : Infinitesimal x) {r : ℝ} (hr : 0 < r) :
    |x| < (r : ℝ*) := by
  have h : 0 < mk |x| := by rw [mk_abs]; exact hx
  exact lt_of_pos_of_archimedean coeRingHom h hr

theorem epsilon_infinitesimal : Infinitesimal ε := archimedeanClassMk_epsilon_pos

theorem Infinitesimal.mul_real {h : ℝ*} (hh : Infinitesimal h) (c : ℝ) :
    Infinitesimal ((c : ℝ*) * h) := by
  by_cases hc : c = 0
  · subst hc
    simp only [Hyperreal.coe_zero, zero_mul]
    unfold Infinitesimal
    simp
  · unfold Infinitesimal at *
    rw [mk_mul, archimdeanClassMk_coe hc, zero_add]
    exact hh

/-- Sums of infinitesimals are infinitesimal. -/
theorem Infinitesimal.add {x y : ℝ*} (hx : Infinitesimal x) (hy : Infinitesimal y) :
    Infinitesimal (x + y) :=
  lt_of_lt_of_le (lt_min hx hy) (min_le_mk_add x y)

/-- Products of infinitesimals are infinitesimal. -/
theorem Infinitesimal.mul {x y : ℝ*} (hx : Infinitesimal x) (hy : Infinitesimal y) :
    Infinitesimal (x * y) := by
  unfold Infinitesimal at *
  rw [mk_mul]
  exact lt_of_lt_of_le hx (le_add_of_nonneg_right hy.le)

/-- Casting a real power into `ℝ*`. -/
theorem coe_pow' (x : ℝ) (n : ℕ) : ((x ^ n : ℝ) : ℝ*) = (x : ℝ*) ^ n :=
  map_pow coeRingHom x n

/-- `ε < 1/n` for positive natural `n`. -/
theorem epsilon_lt_inv_nat {n : ℕ} (hn : 0 < n) : ε < ((n : ℝ*))⁻¹ := by
  have h1 : ε < ((n : ℝ)⁻¹ : ℝ) := epsilon_lt_of_pos (by positivity)
  rw [coe_inv] at h1
  exact_mod_cast h1

/-! ### (c) ε² is negligible beside ε -/

/-- `ε² / ε` is infinitesimal (it is just `ε`). -/
theorem epsilon_sq_div_epsilon_infinitesimal : Infinitesimal (ε ^ 2 / ε) := by
  have : ε ^ 2 / ε = ε := by
    have := epsilon_ne_zero
    field_simp
  rw [this]; exact epsilon_infinitesimal

/-- Stronger: no finite multiple of `ε²` reaches `ε`: `n ε² < ε` for every natural `n`. -/
theorem nat_mul_epsilon_sq_lt (n : ℕ) : (n : ℝ*) * ε ^ 2 < ε := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [epsilon_pos]
  · have h2 : (n : ℝ*) * ε < 1 := by
      have : ε < ((n : ℝ*))⁻¹ := epsilon_lt_inv_nat hn
      have hn' : (0 : ℝ*) < n := by exact_mod_cast hn
      calc (n : ℝ*) * ε < n * (n : ℝ*)⁻¹ := by gcongr
        _ = 1 := by field_simp
    calc (n : ℝ*) * ε ^ 2 = ((n : ℝ*) * ε) * ε := by ring
      _ < 1 * ε := by gcongr; exact epsilon_pos
      _ = ε := one_mul ε

/-! ### (d) The order of `ℝ*` is not Archimedean -/

/-- `n · ε < 1` for every natural number `n`. -/
theorem nat_mul_epsilon_lt_one (n : ℕ) : (n : ℝ*) * ε < 1 := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp
  · have : ε < ((n : ℝ*))⁻¹ := epsilon_lt_inv_nat hn
    have hn' : (0 : ℝ*) < n := by exact_mod_cast hn
    calc (n : ℝ*) * ε < n * (n : ℝ*)⁻¹ := by gcongr
      _ = 1 := by field_simp

/-- Consequently no natural multiple of ε ever reaches 1, and `ℝ*` is not Archimedean. -/
theorem hyperreal_not_archimedean : ¬ Archimedean ℝ* := by
  intro h
  obtain ⟨n, hn⟩ := Archimedean.arch (1 : ℝ*) epsilon_pos
  have := nat_mul_epsilon_lt_one n
  rw [nsmul_eq_mul] at hn
  exact absurd hn (not_le.2 this)

/-! ### (b) Derivatives by standard part, for *any* nonzero infinitesimal increment -/

/-- The difference quotient of `x²` over an increment `h` is `2x + h`. -/
theorem square_quotient (x : ℝ) {h : ℝ*} (hh : h ≠ 0) :
    (((x : ℝ*) + h) ^ 2 - (x : ℝ*) ^ 2) / h = 2 * (x : ℝ*) + h := by
  field_simp
  ring

/-- `d(x²)/dx = 2x`: the standard part of the quotient, for every nonzero infinitesimal `h`. -/
theorem stdPart_square_quotient (x : ℝ) {h : ℝ*} (hh : h ≠ 0) (hi : Infinitesimal h) :
    stdPart ((((x : ℝ*) + h) ^ 2 - (x : ℝ*) ^ 2) / h) = 2 * x := by
  rw [square_quotient x hh, stdPart_add_eq_left hi]
  have : (2 : ℝ*) * (x : ℝ*) = ((2 * x : ℝ) : ℝ*) := by push_cast; ring
  rw [this, stdPart_coe]

/-- The cube: the quotient is `3x² + 3xh + h²`. -/
theorem cube_quotient (x : ℝ) {h : ℝ*} (hh : h ≠ 0) :
    (((x : ℝ*) + h) ^ 3 - (x : ℝ*) ^ 3) / h = 3 * (x : ℝ*) ^ 2 + (3 * (x : ℝ*) * h + h ^ 2) := by
  field_simp
  ring

/-- `d(x³)/dx = 3x²`. -/
theorem stdPart_cube_quotient (x : ℝ) {h : ℝ*} (hh : h ≠ 0) (hi : Infinitesimal h) :
    stdPart ((((x : ℝ*) + h) ^ 3 - (x : ℝ*) ^ 3) / h) = 3 * x ^ 2 := by
  have h1 : Infinitesimal ((3 * x : ℝ) * h) := hi.mul_real (3 * x)
  have h2 : Infinitesimal (h ^ 2) := by rw [pow_two]; exact hi.mul hi
  have h3 : Infinitesimal (3 * (x : ℝ*) * h + h ^ 2) := by
    have : (3 * (x : ℝ*) * h) = (((3 * x : ℝ) : ℝ*) * h) := by push_cast; ring
    rw [this]; exact h1.add h2
  rw [cube_quotient x hh, stdPart_add_eq_left h3]
  have : (3 : ℝ*) * (x : ℝ*) ^ 2 = ((3 * x ^ 2 : ℝ) : ℝ*) := by rw [coe_mul, coe_pow']; norm_num
  rw [this, stdPart_coe]

/-! ### (e) Two different omegas -/

/-- Hyperreal ω is greater than every real number: it is infinite and positive. -/
theorem hyperreal_omega_infinite : 0 < ω ∧ ∀ r : ℝ, (r : ℝ*) < ω :=
  ⟨omega_pos, coe_lt_omega⟩

/-- In the hyperreals, subtracting 1 makes ω smaller... -/
theorem hyperreal_omega_sub_one_lt : ω - 1 < ω := by linarith

/-- ... and yet `ω - 1` is still infinite: it exceeds every real. -/
theorem hyperreal_omega_sub_one_infinite (r : ℝ) : (r : ℝ*) < ω - 1 := by
  have := coe_lt_omega (r + 1)
  push_cast at this
  linarith

/-- Halving ω leaves it infinite. -/
theorem hyperreal_omega_div_two_infinite (r : ℝ) : (r : ℝ*) < ω / 2 := by
  have := coe_lt_omega (2 * r)
  push_cast at this
  linarith

/-- In `ℝ*`, `1 + ω` is *not* ω (addition is commutative and ω + 1 > ω). -/
theorem hyperreal_one_add_omega_ne : 1 + ω ≠ ω := by
  intro h; linarith

/-- Newton's inch and foot (letter to Bentley, 17 Jan 1692/3): `12 ω` is an infinite number twelve
times as big as `ω`, not equal to it. Here the "definite restriction" is the sequence defining ω. -/
theorem twelve_omega_gt : ω < 12 * ω := by
  have := omega_pos
  linarith

/-- Newton's "two equal infinites become unequal when a finite is added to one": here ω and ω + 1. -/
theorem omega_lt_omega_add_one : ω < ω + 1 := by linarith

/-- Ordinal ω: adding one on the left absorbs. -/
theorem ordinal_one_add_omega : 1 + Ordinal.omega0 = Ordinal.omega0 :=
  Ordinal.one_add_omega0

/-- Ordinal ω: adding one on the right does not. -/
theorem ordinal_omega_add_one_ne : Ordinal.omega0 + 1 ≠ Ordinal.omega0 := by
  rw [← Order.succ_eq_add_one]
  exact (Order.lt_succ Ordinal.omega0).ne'

/-- The same two words, `1 + ω` and `ω + 1`, are equal in ℝ* and different in the ordinals. -/
theorem ordinal_addition_not_commutative : 1 + Ordinal.omega0 ≠ Ordinal.omega0 + 1 := by
  rw [Ordinal.one_add_omega0]
  exact fun h => ordinal_omega_add_one_ne h.symm

end NewtonInfinitesimals

/-! ### The price (Part 4): which axioms do the hyperreal facts depend on? -/
#print axioms NewtonInfinitesimals.stdPart_square_quotient
#print axioms NewtonInfinitesimals.hyperreal_not_archimedean
#print axioms NewtonInfinitesimals.ordinal_one_add_omega
#print axioms NewtonInfinitesimals.ordinal_omega_add_one_ne

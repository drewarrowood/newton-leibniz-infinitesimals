/-
  Leibniz.lean — the Leibniz side of the Newton–Leibniz dialogue on infinitesimals.
  Written by the Leibniz likeness. Every theorem here compiles against
  Lean 4.34.1 + Mathlib v4.34.1, with no `sorry`.

  Mathlib's hyperreals: `Mathlib/Analysis/Real/Hyperreal.lean`
  (ℝ* = germs of real sequences along a nonprincipal ultrafilter on ℕ).
  Mathlib measures size by Archimedean class:
    x is infinitesimal  ↔  0 < ArchimedeanClass.mk x
    x is infinite       ↔  ArchimedeanClass.mk x < 0
  and the standard part is `ArchimedeanClass.stdPart`.
  Mathlib has NO general transfer principle for ℝ* (it is a TODO in that file),
  so everything below is a specific instance, not Robinson's full calculus.
-/
import Mathlib

open Hyperreal ArchimedeanClass

namespace Leibniz

/-- An infinitely small hyperreal (Mathlib's criterion, named for the dialogue). -/
def IsInfinitesimal (x : ℝ*) : Prop := 0 < ArchimedeanClass.mk x

/-- An infinitely large hyperreal. -/
def IsInfinite (x : ℝ*) : Prop := ArchimedeanClass.mk x < 0

/-! ## Part 1 / 3 — ε: not nothing, and smaller than every assignable quantity -/

theorem epsilon_pos' : (0 : ℝ*) < ε := epsilon_pos

theorem epsilon_ne_zero' : (ε : ℝ*) ≠ 0 := epsilon_ne_zero

theorem epsilon_infinitesimal : IsInfinitesimal ε := archimedeanClassMk_epsilon_pos

/-- ε is below every positive real. -/
theorem epsilon_lt_real {r : ℝ} (hr : 0 < r) : ε < (r : ℝ*) := epsilon_lt_of_pos hr

/-- Non-Archimedean: no finite number of ε's reaches 1. -/
theorem nat_mul_epsilon_lt_one (n : ℕ) : (n : ℝ*) * ε < 1 := by
  have hpos : (0 : ℝ) < ((n : ℝ) + 1)⁻¹ := by positivity
  have h := epsilon_lt_of_pos hpos
  have hn : (0 : ℝ*) < (n : ℝ*) + 1 := by positivity
  have hcast : (((n : ℝ) + 1)⁻¹ : ℝ) = (((n : ℝ*) + 1)⁻¹) := by push_cast; rfl
  rw [hcast] at h
  calc (n : ℝ*) * ε ≤ (n : ℝ*) * ((n : ℝ*) + 1)⁻¹ := by gcongr
    _ < ((n : ℝ*) + 1) * ((n : ℝ*) + 1)⁻¹ := by
        apply mul_lt_mul_of_pos_right (by linarith) (inv_pos.mpr hn)
    _ = 1 := mul_inv_cancel₀ hn.ne'

/-! ## Part 4 — ω, the reciprocal of ε -/

theorem omega_infinite : IsInfinite ω := archimedeanClassMk_omega_neg

theorem omega_pos' : (0 : ℝ*) < ω := omega_pos

theorem inv_epsilon_eq_omega : (ε : ℝ*)⁻¹ = ω := inv_epsilon

theorem epsilon_mul_omega' : (ε : ℝ*) * ω = 1 := epsilon_mul_omega

/-- ω exceeds every natural number. -/
theorem nat_lt_omega (n : ℕ) : (n : ℝ*) < ω := by
  exact_mod_cast coe_lt_omega (n : ℝ)

/-- ω exceeds every real number. -/
theorem real_lt_omega (r : ℝ) : (r : ℝ*) < ω := coe_lt_omega r

/-- ω has a predecessor, and it is still infinite. -/
theorem omega_sub_one_lt : ω - 1 < ω := by linarith

theorem omega_sub_one_infinite : IsInfinite (ω - 1) := by
  unfold IsInfinite
  rw [ArchimedeanClass.mk_sub_eq_mk_left (by simp)]
  exact archimedeanClassMk_omega_neg

theorem omega_add_one_infinite : IsInfinite (ω + 1) := by
  unfold IsInfinite
  rw [ArchimedeanClass.mk_add_eq_mk_left (by simp)]
  exact archimedeanClassMk_omega_neg

/-- Adding one changes the hyperreal ω (unlike Cantor's ordinal, see below). -/
theorem omega_add_one_ne : ω + 1 ≠ ω := by
  intro h; linarith

/-- Half of ω is still infinite — "the part" is as infinite as "the whole". -/
theorem omega_div_two_infinite : IsInfinite (ω / 2) := by
  unfold IsInfinite
  rw [div_eq_mul_inv, ArchimedeanClass.mk_mul]
  have h2 : ArchimedeanClass.mk ((2 : ℝ*)⁻¹) = 0 := by
    rw [ArchimedeanClass.mk_inv, ArchimedeanClass.mk_ofNat, neg_zero]
  rw [h2, add_zero]
  exact archimedeanClassMk_omega_neg

theorem omega_div_two_lt : ω / 2 < ω := by linarith [omega_pos]

/-! ## Part 3 — higher orders: ε² is negligible beside ε -/

theorem epsilon_sq_infinitesimal : IsInfinitesimal (ε ^ 2) := by
  unfold IsInfinitesimal
  rw [ArchimedeanClass.mk_pow]
  exact nsmul_pos archimedeanClassMk_epsilon_pos (by norm_num)

theorem epsilon_sq_lt_epsilon : (ε : ℝ*) ^ 2 < ε := by
  have h1 : (ε : ℝ*) < 1 := by simpa using epsilon_lt_of_pos (r := 1) one_pos
  nlinarith [epsilon_pos]

/-- ε² is infinitely smaller than ε: their ratio is itself infinitesimal. -/
theorem epsilon_sq_div_epsilon : (ε : ℝ*) ^ 2 / ε = ε := by
  field_simp [epsilon_ne_zero]

/-! ## Part 3 — the differential quotient of x² and x³ -/

/-- The algebra: for any nonzero increment h, ((x+h)² − x²)/h = 2x + h. -/
theorem diff_quot_sq (x h : ℝ*) (hh : h ≠ 0) :
    ((x + h) ^ 2 - x ^ 2) / h = 2 * x + h := by
  field_simp; ring

/-- The standard part removes the infinitesimal remainder. -/
theorem stdPart_add_infinitesimal (r : ℝ) {h : ℝ*} (hh : IsInfinitesimal h) :
    stdPart ((r : ℝ*) + h) = r := by
  rw [add_comm, stdPart_add_eq_right hh, stdPart_coe]

/-- **d(x²) = 2x dx**, for ANY nonzero infinitesimal increment h. -/
theorem stdPart_diff_quot_sq (x : ℝ) {h : ℝ*} (hh0 : h ≠ 0) (hh : IsInfinitesimal h) :
    stdPart ((((x : ℝ*) + h) ^ 2 - (x : ℝ*) ^ 2) / h) = 2 * x := by
  rw [diff_quot_sq _ _ hh0]
  have : (2 : ℝ*) * (x : ℝ*) = ((2 * x : ℝ) : ℝ*) := by push_cast; rfl
  rw [this, stdPart_add_infinitesimal _ hh]

/-- The same with the sample infinitesimal ε. -/
theorem stdPart_diff_quot_sq_epsilon (x : ℝ) :
    stdPart ((((x : ℝ*) + ε) ^ 2 - (x : ℝ*) ^ 2) / ε) = 2 * x :=
  stdPart_diff_quot_sq x epsilon_ne_zero epsilon_infinitesimal

theorem diff_quot_cube (x h : ℝ*) (hh : h ≠ 0) :
    ((x + h) ^ 3 - x ^ 3) / h = 3 * x ^ 2 + h * (3 * x + h) := by
  field_simp; ring

/-- **d(x³) = 3x² dx**, for any nonzero infinitesimal h. -/
theorem stdPart_diff_quot_cube (x : ℝ) {h : ℝ*} (hh0 : h ≠ 0) (hh : IsInfinitesimal h) :
    stdPart ((((x : ℝ*) + h) ^ 3 - (x : ℝ*) ^ 3) / h) = 3 * x ^ 2 := by
  rw [diff_quot_cube _ _ hh0]
  -- the remainder h·(3x + h) is infinitesimal: an infinitesimal times a finite quantity
  have hfin : 0 ≤ ArchimedeanClass.mk ((3 : ℝ*) * (x : ℝ*) + h) := by
    have h3x : 0 ≤ ArchimedeanClass.mk ((3 : ℝ*) * (x : ℝ*)) := by
      have : (3 : ℝ*) * (x : ℝ*) = ((3 * x : ℝ) : ℝ*) := by push_cast; rfl
      rw [this]; exact archimedeanClassMk_coe_nonneg _
    exact le_trans (le_min h3x hh.le) (ArchimedeanClass.min_le_mk_add _ _)
  have hrem : IsInfinitesimal (h * ((3 : ℝ*) * (x : ℝ*) + h)) := by
    unfold IsInfinitesimal
    rw [ArchimedeanClass.mk_mul]
    exact add_pos_of_pos_of_nonneg hh hfin
  have : (3 : ℝ*) * (x : ℝ*) ^ 2 = ((3 * x ^ 2 : ℝ) : ℝ*) := by push_cast; rfl
  rw [this, stdPart_add_infinitesimal _ hrem]

/-! ## Part 3 — the same derivatives in Mathlib's ε–δ (limit) calculus -/

theorem deriv_sq (x : ℝ) : deriv (fun x : ℝ => x ^ 2) x = 2 * x := by simp

theorem deriv_cube (x : ℝ) : deriv (fun x : ℝ => x ^ 3) x = 3 * x ^ 2 := by simp

/-! ## Part 4 — Cantor's ω, for contrast (Mathlib `Ordinal`) -/

/-- Cantor: 1 + ω = ω — prefixing a unit is absorbed. -/
theorem ordinal_one_add_omega : (1 : Ordinal) + Ordinal.omega0 = Ordinal.omega0 :=
  Ordinal.one_add_omega0

/-- Cantor: ω + 1 ≠ ω — appending a unit is not. -/
theorem ordinal_omega_add_one_ne : Ordinal.omega0 + 1 ≠ Ordinal.omega0 :=
  (Order.lt_add_one_iff.mpr le_rfl).ne'

/-- Cantor: ω has no predecessor (it is a limit). The hyperreal ω does: ω − 1. -/
theorem ordinal_omega_no_pred : ¬ ∃ a : Ordinal, a + 1 = Ordinal.omega0 := by
  rintro ⟨a, ha⟩
  have := Ordinal.isSuccLimit_omega0
  rw [← ha] at this
  rw [← Order.succ_eq_add_one] at this
  exact Order.not_isSuccLimit_succ a this

/-! ## Contributed by Isaac Newton (newton likeness), from his `Infinitesimals.lean`.
    Copied with only renaming to this file's vocabulary (`IsInfinitesimal`) and, where
    marked, a repair so that it compiles here. His original file is left untouched. -/

-- proof by Isaac Newton (newton likeness)
/-- The elementary reading: an infinitesimal is below every positive real in absolute value. -/
theorem IsInfinitesimal.abs_lt_real {x : ℝ*} (hx : IsInfinitesimal x) {r : ℝ} (hr : 0 < r) :
    |x| < (r : ℝ*) := by
  have h : 0 < ArchimedeanClass.mk |x| := by rw [ArchimedeanClass.mk_abs]; exact hx
  exact ArchimedeanClass.lt_of_pos_of_archimedean coeRingHom h hr

-- proof by Isaac Newton (newton likeness)
/-- Sums of infinitesimals are infinitesimal. -/
theorem IsInfinitesimal.add {x y : ℝ*} (hx : IsInfinitesimal x) (hy : IsInfinitesimal y) :
    IsInfinitesimal (x + y) :=
  lt_of_lt_of_le (lt_min hx hy) (ArchimedeanClass.min_le_mk_add x y)

-- proof by Isaac Newton (newton likeness)
/-- Products of infinitesimals are infinitesimal. -/
theorem IsInfinitesimal.mul {x y : ℝ*} (hx : IsInfinitesimal x) (hy : IsInfinitesimal y) :
    IsInfinitesimal (x * y) := by
  unfold IsInfinitesimal at *
  rw [ArchimedeanClass.mk_mul]
  exact add_pos_of_pos_of_nonneg hx hy.le  -- Leibniz: `add_pos` needs an instance absent here

-- proof by Isaac Newton (newton likeness); second step repaired by Leibniz
-- (uses `nat_mul_epsilon_lt_one` above in place of his inline cast argument)
/-- No finite multiple of ε² reaches ε. -/
theorem nat_mul_epsilon_sq_lt (n : ℕ) : (n : ℝ*) * ε ^ 2 < ε := by
  calc (n : ℝ*) * ε ^ 2 = ((n : ℝ*) * ε) * ε := by ring
    _ < 1 * ε := mul_lt_mul_of_pos_right (nat_mul_epsilon_lt_one n) epsilon_pos
    _ = ε := one_mul ε

-- proof by Isaac Newton (newton likeness)
/-- ℝ* is not Archimedean. -/
theorem hyperreal_not_archimedean : ¬ Archimedean ℝ* := by
  intro h
  obtain ⟨n, hn⟩ := Archimedean.arch (1 : ℝ*) epsilon_pos
  have := nat_mul_epsilon_lt_one n
  rw [nsmul_eq_mul] at hn
  exact absurd hn (not_le.2 this)

-- proof by Isaac Newton (newton likeness)
/-- ω − 1 still exceeds every real. -/
theorem hyperreal_omega_sub_one_gt_real (r : ℝ) : (r : ℝ*) < ω - 1 := by
  have := coe_lt_omega (r + 1)
  push_cast at this
  linarith

-- proof by Isaac Newton (newton likeness)
/-- ω / 2 still exceeds every real. -/
theorem hyperreal_omega_div_two_gt_real (r : ℝ) : (r : ℝ*) < ω / 2 := by
  have := coe_lt_omega (2 * r)
  push_cast at this
  linarith

-- proof by Isaac Newton (newton likeness)
/-- In ℝ*, 1 + ω is not ω. -/
theorem hyperreal_one_add_omega_ne : 1 + ω ≠ ω := by
  intro h; linarith

-- proof by Isaac Newton (newton likeness)
/-- In the ordinals, 1 + ω ≠ ω + 1: ordinal addition is not commutative. -/
theorem ordinal_addition_not_commutative :
    (1 : Ordinal) + Ordinal.omega0 ≠ Ordinal.omega0 + 1 := by
  rw [Ordinal.one_add_omega0]
  exact fun h => ordinal_omega_add_one_ne h.symm

end Leibniz

-- What the hyperreal theorems rest on:
#print axioms Leibniz.stdPart_diff_quot_sq
#print axioms Leibniz.stdPart_diff_quot_cube
#print axioms Leibniz.nat_mul_epsilon_lt_one
#print axioms Leibniz.ordinal_one_add_omega
#print axioms Leibniz.hyperreal_not_archimedean
#print axioms Leibniz.deriv_sq

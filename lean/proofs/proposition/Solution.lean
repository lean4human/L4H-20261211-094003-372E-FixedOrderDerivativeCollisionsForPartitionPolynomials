import Target

open Polynomial
open scoped BigOperators

private def Collision.parts (support : Finset ℕ) (weight : ℕ → ℕ) : Multiset ℕ :=
  support.val.bind (fun k => Multiset.replicate (weight k) k)

private noncomputable def Collision.poly (parts : Multiset ℕ) : Polynomial ℤ :=
  (parts.map (fun i => X ^ i)).sum

private theorem Collision.poly_parts (support : Finset ℕ) (weight : ℕ → ℕ) :
    Collision.poly (Collision.parts support weight) =
      ∑ k ∈ support, C (weight k : ℤ) * X ^ k := by
  induction support using Finset.cons_induction with
  | empty => simp [Collision.poly, Collision.parts]
  | @cons k s hk ih =>
    rw [Finset.sum_cons, ← ih]
    simp only [Collision.poly, Collision.parts, Finset.cons_val, Multiset.cons_bind,
      Multiset.map_add, Multiset.map_replicate, Multiset.sum_add, Multiset.sum_replicate,
      nsmul_eq_mul, map_natCast]

private def Collision.partition (support : Finset ℕ) (weight : ℕ → ℕ)
    (h0 : 0 ∉ support) : Nat.Partition (Collision.parts support weight).sum where
  parts := Collision.parts support weight
  parts_pos := by
    intro i hi
    obtain ⟨k, hk, hki⟩ := Multiset.mem_bind.mp hi
    have e : i = k := Multiset.eq_of_mem_replicate hki
    subst i
    exact Nat.pos_of_ne_zero (fun eq => h0 (eq ▸ hk))
  parts_sum := rfl

private theorem Collision.int_split (a : ℤ) :
    (a.toNat : ℤ) - ((-a).toNat : ℤ) = a := by
  by_cases h : 0 ≤ a
  · rw [Int.toNat_of_nonneg h]
    have h' : -a ≤ 0 := by omega
    rw [show (-a).toNat = 0 by omega]
    simp
  · have h' : 0 ≤ -a := by omega
    rw [Int.toNat_of_nonneg h', show a.toNat = 0 by omega]
    simp

private theorem Collision.poly_split (f : Polynomial ℤ) :
    Collision.poly (Collision.parts f.support (fun i => (f.coeff i).toNat)) -
      Collision.poly (Collision.parts f.support (fun i => (-f.coeff i).toNat)) = f := by
  rw [Collision.poly_parts, Collision.poly_parts, ← Finset.sum_sub_distrib]
  conv_rhs => rw [f.as_sum_support_C_mul_X_pow]
  apply Finset.sum_congr rfl
  intro k hk
  rw [← sub_mul, ← map_sub, Collision.int_split]

private theorem Collision.iterate_rec (r : ℕ) (f : Polynomial ℤ) :
    Nat.rec f (fun _ g => Polynomial.derivative g) r = Polynomial.derivative^[r] f := by
  induction r with
  | zero => rfl
  | succ r ih =>
    change derivative (Nat.rec (motive := fun _ => Polynomial ℤ) f
      (fun _ g => derivative g) r) = _
    rw [ih, Function.iterate_succ_apply']

private theorem Collision.eval_zero (d r : ℕ) (hr : r ≤ d) :
    (Polynomial.derivative^[r] (X * (X - 1) ^ (d + 1) : Polynomial ℤ)).eval 1 = 0 := by
  obtain ⟨g, hg⟩ := pow_sub_dvd_iterate_derivative_of_pow_dvd r
    (dvd_mul_left ((X - 1 : Polynomial ℤ) ^ (d + 1)) X)
  rw [hg, eval_mul, eval_pow, eval_sub, eval_X, eval_one, sub_self,
    zero_pow (by omega : d + 1 - r ≠ 0), zero_mul]

private theorem Collision.coeff_zero (d : ℕ) :
    (X * (X - 1) ^ (d + 1) : Polynomial ℤ).coeff 0 = 0 := by
  rw [coeff_zero_eq_eval_zero]
  simp

theorem wishpool_solution : wishpool_target_prop := by
  dsimp only [wishpool_target_prop]
  intro d hd
  let f : Polynomial ℤ := X * (X - 1) ^ (d + 1)
  have h0 : 0 ∉ f.support := by
    rw [mem_support_iff]
    exact not_not_intro (Collision.coeff_zero d)
  let p := Collision.partition f.support (fun i => (f.coeff i).toNat) h0
  let q := Collision.partition f.support (fun i => (-f.coeff i).toNat) h0
  have hs : Collision.poly p.parts - Collision.poly q.parts = f := Collision.poly_split f
  refine ⟨_, _, p, q, ?_, ?_⟩
  · intro he
    rw [he, sub_self] at hs
    have hbase : (X - 1 : Polynomial ℤ) ≠ 0 := by
      intro h
      have e := congrArg (fun f : Polynomial ℤ => f.coeff 1) h
      norm_num [Polynomial.coeff_one] at e
    exact (mul_ne_zero X_ne_zero (pow_ne_zero _ hbase)) hs.symm
  · intro r hr
    change (Nat.rec (motive := fun _ => Polynomial ℤ) (Collision.poly p.parts) (fun _ g => derivative g) r).eval 1 =
      (Nat.rec (motive := fun _ => Polynomial ℤ) (Collision.poly q.parts) (fun _ g => derivative g) r).eval 1
    rw [Collision.iterate_rec, Collision.iterate_rec, ← sub_eq_zero, ← eval_sub,
      ← iterate_derivative_sub, hs]
    exact Collision.eval_zero d r hr

import Mathlib

def wishpool_target_prop : Prop :=
  let partitionPolynomial (n : ℕ) (p : Nat.Partition n) : Polynomial ℤ :=
    (p.parts.map (fun i => (Polynomial.X : Polynomial ℤ) ^ i)).sum
  let iteratedDerivative (r : ℕ) (f : Polynomial ℤ) : Polynomial ℤ :=
    Nat.rec (motive := fun _ => Polynomial ℤ) f (fun _ g => Polynomial.derivative g) r
  ∀ d : ℕ, 0 < d →
    ∃ (n m : ℕ) (p : Nat.Partition n) (q : Nat.Partition m),
      p.parts ≠ q.parts ∧
        ∀ r : ℕ, r ≤ d →
          (iteratedDerivative r (partitionPolynomial n p)).eval 1 =
          (iteratedDerivative r (partitionPolynomial m q)).eval 1

import Mathlib

def wishpool_target_prop : Prop :=
  let partitionPolynomial (n : ℕ) (p : Nat.Partition n) : Polynomial ℤ :=
    (p.parts.map (fun i => (Polynomial.X : Polynomial ℤ) ^ i)).sum
  ∀ d : ℕ, 0 < d →
    ∃ (n m : ℕ) (p : Nat.Partition n) (q : Nat.Partition m),
      p.parts ≠ q.parts ∧
        ∀ r : ℕ, r ≤ d →
          (Function.iterate (Polynomial.derivative : Polynomial ℤ → Polynomial ℤ) r
            (partitionPolynomial n p)).eval 1 =
          (Function.iterate (Polynomial.derivative : Polynomial ℤ → Polynomial ℤ) r
            (partitionPolynomial m q)).eval 1

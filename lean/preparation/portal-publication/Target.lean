import Mathlib.Data.Bool.Basic

universe u

/-- Corollary 9.3 of arXiv:2206.08906v1, the tetrahedron equation for an
elementary 2-solution `(x, F x y z, z)`. -/
def BardakovTernaryReconstruction.IsElementaryTwo {X : Type u}
    (F : X → X → X → X) : Prop :=
  ∀ x y z t p q : X,
    F (F x y z) (F x t p) q = F x (F y t q) (F z p q)

/-- Proposition 9.11's operation `x . (y ◦ z)`. -/
def BardakovTernaryReconstruction.reconstruct {X : Type u}
    (F : X → X → X → X) (c : X) (i : X → X) (x y z : X) : X :=
  F x (i (F c y z)) c

/-- Question 9.12 of arXiv:2206.08906v1. The hypotheses concern the
original operation `F`, the chosen element `c`, and the unary map `i`. -/
def wishpool_target_prop : Prop :=
  ∀ (X : Type u) (F : X → X → X → X) (c : X) (i : X → X),
    BardakovTernaryReconstruction.IsElementaryTwo F →
    F c c c = c →
    (∀ x : X, i (F c x c) = x) →
    (∀ x : X, F c (i x) c = x) →
    (∀ x y : X, F (i x) (i y) c = i (F x y c)) →
    (∀ x y : X, F c (i x) (i y) = i (F c x y)) →
    ∀ x y z : X, F x y z = BardakovTernaryReconstruction.reconstruct F c i x y z

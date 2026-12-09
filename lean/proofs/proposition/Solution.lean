import Target

universe u

/-- On the two-element field, use the ternary operation `y + x * z`.
The universe lift lets the same counterexample instantiate the target at any universe. -/
private def bardakovBoolTernary (x y z : ULift.{u} Bool) : ULift.{u} Bool :=
  ⟨Bool.xor y.down (x.down && z.down)⟩

private theorem bardakovBoolIsElementaryTwo :
    BardakovTernaryReconstruction.IsElementaryTwo bardakovBoolTernary := by
  rintro ⟨x⟩ ⟨y⟩ ⟨z⟩ ⟨t⟩ ⟨p⟩ ⟨q⟩
  cases x <;> cases y <;> cases z <;> cases t <;> cases p <;> cases q <;> rfl

/-- The common basepoint for the counterexample is `false` and the inverse
map is the identity. Reconstruction returns the middle argument. -/
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro reconstructs
  have equality := reconstructs (ULift Bool) bardakovBoolTernary ⟨false⟩ id
    bardakovBoolIsElementaryTwo rfl (by rintro ⟨x⟩; cases x <;> rfl)
    (by rintro ⟨x⟩; cases x <;> rfl) (fun _ _ => rfl) (fun _ _ => rfl)
    ⟨true⟩ ⟨false⟩ ⟨true⟩
  have contradiction : true = false := congrArg ULift.down equality
  cases contradiction

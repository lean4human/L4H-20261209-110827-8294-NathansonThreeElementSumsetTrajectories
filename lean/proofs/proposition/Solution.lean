-- trureturing-ref: 775935691cbcfb5437c73b046757cfe04ff96ca1
import Target
import D5.S3.Arith.Additive.NathansonTripleSumsetTrajectories

open scoped Pointwise

private theorem sumset_eq_nsmul (A : Finset ℤ) (h : ℕ) :
    NathansonP12.sumset A h = h • A := by
  induction h with
  | zero =>
      rw [NathansonP12.sumset, zero_nsmul]
      ext x
      rw [Finset.mem_singleton, Finset.mem_zero]
  | succ h ih => rw [NathansonP12.sumset, ih, succ_nsmul]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro ℓ hℓ trajectory
  let profile (b : ℕ) (i : Fin ℓ) : ℕ := NathansonP12.trajectoryEntry (i.val + 1) b
  have hUpstream :
      trajectory ∈ (Finset.Icc 2 (ℓ + 1)).image profile ↔
        ∃ A : Finset ℤ, A.card = 3 ∧
          ∀ i : Fin ℓ, trajectory i = ((i.val + 1) • A).card :=
    (D5.S3.Arith.Additive.NathansonTripleSumsetTrajectories.three_element_sumset_trajectories
      ℓ hℓ).2 trajectory
  have hRealizable :
      trajectory ∈ (Finset.Icc 2 (ℓ + 1)).image profile ↔
        ∃ A : Finset ℤ, A.card = 3 ∧
          ∀ i : Fin ℓ, trajectory i = (NathansonP12.sumset A (i.val + 1)).card := by
    simpa only [sumset_eq_nsmul] using hUpstream
  rw [← hRealizable, Finset.mem_image]
  constructor
  · rintro ⟨b, hb, rfl⟩
    obtain ⟨hbLower, hbUpper⟩ := Finset.mem_Icc.mp hb
    exact ⟨b, hbLower, hbUpper, fun _ => rfl⟩
  · rintro ⟨b, hbLower, hbUpper, hFormula⟩
    refine ⟨b, Finset.mem_Icc.mpr ⟨hbLower, hbUpper⟩, ?_⟩
    funext i
    exact (hFormula i).symm

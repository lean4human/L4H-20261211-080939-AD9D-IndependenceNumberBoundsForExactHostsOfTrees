import Target

open SimpleGraph

private theorem cycleHostCertificate :
    ∀ e : Fin 3 → Fin 4, Function.Injective e →
      ∃ f : Fin 3 → Fin 3, Function.Bijective f ∧
        ∀ i j : Fin 3, (pathGraph 3).Adj i j ↔ (cycleGraph 4).Adj (e (f i)) (e (f j)) := by
  decide +kernel

private theorem pathIndependentCertificate :
    ∀ e : Fin 3 → Fin 3, Function.Injective e →
      ¬ (∀ i j : Fin 3, ¬ (pathGraph 3).Adj (e i) (e j)) := by
  decide +kernel

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  let endpoints : Fin 2 ↪ Fin 3 :=
    ⟨![0, 2], by decide⟩
  have hi : ∀ i j : Fin 2, ¬ (pathGraph 3).Adj (endpoints i) (endpoints j) := by
    decide
  have hmax (b : ℕ)
      (hb : ∃ e : Fin b ↪ Fin 3, ∀ i j : Fin b, ¬ (pathGraph 3).Adj (e i) (e j)) :
      b ≤ 2 := by
    obtain ⟨e, he⟩ := hb
    by_contra hn
    have hb3 : 3 ≤ b := by omega
    let f : Fin 3 → Fin 3 := fun i => e (Fin.castLE hb3 i)
    have hf : Function.Injective f := e.injective.comp (Fin.castLE_injective hb3)
    exact pathIndependentCertificate f hf (fun i j => he _ _)
  have hout := h 3 (pathGraph 3) (by decide) (isTree_pathGraph.mpr (by decide))
    2 ⟨endpoints, hi⟩ hmax
  have hbad := hout.2 4 (cycleGraph 4) ⟨by decide, ?_⟩
  · omega
  · intro e
    obtain ⟨f, hf, hadj⟩ := cycleHostCertificate e e.injective
    exact Or.inl ⟨
      { Equiv.ofBijective f hf with
        map_rel_iff' := fun {i j} => (hadj i j).symm }⟩

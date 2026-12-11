import Mathlib

def wishpool_target_prop : Prop :=
  let independentSize (k : ℕ) (T : SimpleGraph (Fin k)) (a : ℕ) : Prop :=
    ∃ e : Fin a ↪ Fin k, ∀ i j : Fin a, ¬ T.Adj (e i) (e j)
  let exactHost (k m : ℕ) (T : SimpleGraph (Fin k)) (G : SimpleGraph (Fin m)) : Prop :=
    k ≤ m ∧ ∀ e : Fin k ↪ Fin m,
      Nonempty (SimpleGraph.Iso T (G.comap e)) ∨
        (¬ SimpleGraph.IsContained T (G.comap e) ∧
          ¬ SimpleGraph.IsContained (G.comap e) T)
  ∀ (k : ℕ) (T : SimpleGraph (Fin k)), 1 ≤ k → T.IsTree →
    ∀ a : ℕ, independentSize k T a →
      (∀ b : ℕ, independentSize k T b → b ≤ a) →
      (∃ (m : ℕ) (G : SimpleGraph (Fin m)),
        exactHost k m T G ∧ (a - 1) * (k - 1) ≤ m) ∧
      (∀ (m : ℕ) (G : SimpleGraph (Fin m)),
        exactHost k m T G → m ≤ (a - 1) * k)

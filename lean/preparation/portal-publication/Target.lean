import Mathlib

private def erdos629Choosable {v : ℕ} (G : SimpleGraph (Fin v)) (k : ℕ) : Prop :=
  ∀ lists : Fin v → Finset ℕ, (∀ i, (lists i).card = k) →
    ∃ coloring : Fin v → ℕ,
      (∀ i, coloring i ∈ lists i) ∧
      (∀ i j, G.Adj i j → coloring i ≠ coloring j)

private def erdos629ObstructionOrders (k : ℕ) : Set ℕ :=
  {v | ∃ G : SimpleGraph (Fin v), G.Colorable 2 ∧ ¬ erdos629Choosable G k}

private noncomputable def erdos629N (k : ℕ) : ℕ :=
  sInf (erdos629ObstructionOrders k)

private def erdos629HasPropertyB (family : Finset (Finset ℕ)) : Prop :=
  ∃ B : Set ℕ, ∀ A ∈ family,
    (∃ a : ℕ, a ∈ A ∧ a ∈ B) ∧ (∃ a : ℕ, a ∈ A ∧ a ∉ B)

private noncomputable def erdos629M (k : ℕ) : ℕ :=
  sInf {m : ℕ | ∃ family : Finset (Finset ℕ),
    family.card = m ∧ (∀ A ∈ family, A.card = k) ∧
      ¬ erdos629HasPropertyB family}

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 3 < k → erdos629N k < 2 * erdos629M k

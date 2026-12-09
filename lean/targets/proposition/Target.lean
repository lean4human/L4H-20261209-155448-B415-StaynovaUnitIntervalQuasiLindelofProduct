import Mathlib

open Set TopologicalSpace
open scoped Topology

universe u

/-- Staynova's Definition 1.2, with closure in the ambient space. -/
def StaynovaIsQuasiLindelof (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F →
    ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → F ⊆ ⋃₀ 𝒰 →
      ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ F ⊆ closure (⋃₀ 𝒱)

/-- The unit interval times any Hausdorff quasi-Lindelöf space is quasi-Lindelöf. -/
def wishpool_target_prop : Prop :=
  ∀ (X : Type u) [TopologicalSpace X] [T2Space X],
    StaynovaIsQuasiLindelof X → StaynovaIsQuasiLindelof (unitInterval × X)

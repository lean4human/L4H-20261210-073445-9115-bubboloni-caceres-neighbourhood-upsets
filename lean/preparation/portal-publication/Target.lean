import Mathlib

universe u

variable {α : Type u} [Fintype α] [DecidableEq α]

/-- The closed neighbourhood of a vertex. -/
noncomputable def BubboloniCaceresUpsets.closedNeighbourhood (G : SimpleGraph α)
    (x : α) : Finset α := by
  classical
  exact Finset.univ.filter (fun y => x = y ∨ G.Adj x y)

/-- The common closed neighbourhood, including all vertices when X is empty. -/
noncomputable def BubboloniCaceresUpsets.common (G : SimpleGraph α)
    (X : Finset α) : Finset α := by
  classical
  exact Finset.univ.filter
    (fun y => ∀ x ∈ X, y ∈ BubboloniCaceresUpsets.closedNeighbourhood G x)

noncomputable def BubboloniCaceresUpsets.convex (G : SimpleGraph α)
    (K : Finset α) : Prop :=
  K = ∅ ∨ ∃ Y, BubboloniCaceresUpsets.common G Y = K

/-- The neighbourhood-convex hull fixes the empty set. -/
noncomputable def BubboloniCaceresUpsets.hull (G : SimpleGraph α) (X : Finset α) : Finset α :=
  if X = ∅ then ∅ else BubboloniCaceresUpsets.common G (BubboloniCaceresUpsets.common G X)

noncomputable def BubboloniCaceresUpsets.extremes (G : SimpleGraph α)
    (K : Finset α) : Finset α := by
  classical
  exact K.filter (fun x => BubboloniCaceresUpsets.convex G (K.erase x))

/-- Bubboloni and Cáceres, arXiv:2608.25912v1, pp. 25–26. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type u) [Fintype V] [DecidableEq V] [Nonempty V] (G : SimpleGraph V),
    (∀ K, BubboloniCaceresUpsets.convex G K →
      BubboloniCaceresUpsets.hull G (BubboloniCaceresUpsets.extremes G K) = K) →
    ∀ U : Finset V,
      (∀ x ∈ U, ∀ y, BubboloniCaceresUpsets.closedNeighbourhood G x ⊆
        BubboloniCaceresUpsets.closedNeighbourhood G y → y ∈ U) →
      BubboloniCaceresUpsets.convex G U

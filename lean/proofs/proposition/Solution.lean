-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Graph.BubboloniCaceresNeighbourhoodUpsets

universe u

theorem wishpool_solution :
  ∀ (V : Type u) [Fintype V] [DecidableEq V] [Nonempty V] (G : SimpleGraph V),
    (∀ K, BubboloniCaceresUpsets.convex G K →
      BubboloniCaceresUpsets.hull G (BubboloniCaceresUpsets.extremes G K) = K) →
    ∀ U : Finset V,
      (∀ x ∈ U, ∀ y, BubboloniCaceresUpsets.closedNeighbourhood G x ⊆
        BubboloniCaceresUpsets.closedNeighbourhood G y → y ∈ U) →
      BubboloniCaceresUpsets.convex G U := by
  intro V instFintype instDecidableEq instNonempty G geometry U upset
  exact D5.S3.Combinatorics.Graph.BubboloniCaceresNeighbourhoodUpsets.result G geometry U upset

-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Graph.BubboloniCaceresNeighbourhoodUpsets

universe u

theorem wishpool_solution : wishpool_target_prop.{u} := by
  unfold wishpool_target_prop
  intro V instFintype instDecidableEq instNonempty G geometry U upset
  exact D5.S3.Combinatorics.Graph.BubboloniCaceresNeighbourhoodUpsets.result G geometry U upset

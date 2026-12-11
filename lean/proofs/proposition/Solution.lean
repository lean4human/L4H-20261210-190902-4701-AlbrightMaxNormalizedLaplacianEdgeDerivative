-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.SpectralGraph.AlbrightMaxEdgeDerivative

theorem wishpool_solution : wishpool_target_prop := by
  obtain ⟨upper, connected, distinct, _, _, basis, _, attained⟩ :=
    D5.S3.Combinatorics.SpectralGraph.AlbrightMaxEdgeDerivative.result
  constructor
  · exact ⟨3, SimpleGraph.pathGraph 3, inferInstance, 0, 2, 1, 1,
      by decide, connected, distinct, by decide, basis, attained⟩
  · rintro d ⟨n, G, adj, x, y, lam, k, hn, hG, hxy, hk, b, rfl⟩
    exact (@upper n G adj hn hG x y hxy lam k hk b).2.1

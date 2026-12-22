import AstraMath.Incomparable.Sharding
namespace AstraMath.Incomparable

theorem no_tiling_of_pruned_shapes {n : ℕ} (hn : 0 < n)
    (table : List (List Shape))
    (ht : shapeSets (allShapes n).length (allShapes n) (n^3) = table)
    (hc : ∀ R ∈ table, 2 ≤ R.toFinset.card →
      prunedSearch R.length (probes n) (uniquePlacements n R) R = false) :
    ∀ T, ¬ IsIncomparableTiling n T := by
  intro T h
  obtain ⟨R,hR,he⟩ := tiling_shapeSets h
  have hcard := (tiling_shapes h).2.2.2
  rw [← he] at hcard
  have hf := hc R (ht ▸ hR) hcard
  have ht' := prunedSearch_complete R.length (probes n) (uniquePlacements n R) R T
    h.2.1 (tiling_shape_injective h) h.2.2.2.1
    (fun B hB => mem_uniquePlacements (h.2.1 B hB)
      (List.mem_toFinset.mp (he ▸ Finset.mem_image.mpr ⟨B,hB,rfl⟩)))
    (fun s hs => by
      have hs' := List.mem_toFinset.mpr hs
      rw [he] at hs'
      exact Finset.mem_image.mp hs')
    (fun p hp => h.2.2.2.2 p (probes_inside hn hp))
  rw [hf] at ht'
  contradiction

#print axioms no_tiling_of_pruned_shapes
end AstraMath.Incomparable

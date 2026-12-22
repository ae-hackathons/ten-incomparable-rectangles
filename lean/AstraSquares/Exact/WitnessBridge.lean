import AstraSquares.Exact.CandidateMembership
import AstraSquares.Exact.PackingBridge
import AstraSquares.TenWitnesses
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def bridgeShapes29 : List Shape := [(1,1,25),(1,2,20),(1,3,19),(1,4,18),(1,5,17),(1,6,16),(1,7,15),(1,8,14),(1,9,13),(1,11,12)]
theorem bridgeShapes29_member : bridgeShapes29 ∈ candidates 29 10 := by
  unfold bridgeShapes29 candidates
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  decide +kernel
theorem witness29_bridge : ∃ R ∈ candidates 29 10, R.toFinset = tenWitness29.image shape ∧ R.length = 10 ∧ R.Nodup ∧ packingSearch 29 R = true := by
  have he : bridgeShapes29.toFinset = tenWitness29.image shape := by decide +kernel
  exact ⟨bridgeShapes29,bridgeShapes29_member,he,by decide +kernel,by decide +kernel,packingSearch_of_tiling tenWitness29_is_tiling he⟩
#print axioms witness29_bridge
def bridgeShapes30 : List Shape := [(1,1,26),(1,2,21),(1,3,20),(1,4,19),(1,5,18),(1,6,17),(1,7,16),(1,8,15),(1,10,14),(1,11,12)]
theorem bridgeShapes30_member : bridgeShapes30 ∈ candidates 30 10 := by
  unfold bridgeShapes30 candidates
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  decide +kernel
theorem witness30_bridge : ∃ R ∈ candidates 30 10, R.toFinset = tenWitness30.image shape ∧ R.length = 10 ∧ R.Nodup ∧ packingSearch 30 R = true := by
  have he : bridgeShapes30.toFinset = tenWitness30.image shape := by decide +kernel
  exact ⟨bridgeShapes30,bridgeShapes30_member,he,by decide +kernel,by decide +kernel,packingSearch_of_tiling tenWitness30_is_tiling he⟩
#print axioms witness30_bridge
def bridgeShapes31 : List Shape := [(1,1,27),(1,2,22),(1,3,21),(1,4,19),(1,5,18),(1,6,17),(1,8,16),(1,9,15),(1,10,14),(1,12,13)]
theorem bridgeShapes31_member : bridgeShapes31 ∈ candidates 31 10 := by
  unfold bridgeShapes31 candidates
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  decide +kernel
theorem witness31_bridge : ∃ R ∈ candidates 31 10, R.toFinset = tenWitness31.image shape ∧ R.length = 10 ∧ R.Nodup ∧ packingSearch 31 R = true := by
  have he : bridgeShapes31.toFinset = tenWitness31.image shape := by decide +kernel
  exact ⟨bridgeShapes31,bridgeShapes31_member,he,by decide +kernel,by decide +kernel,packingSearch_of_tiling tenWitness31_is_tiling he⟩
#print axioms witness31_bridge
def bridgeShapes32 : List Shape := [(1,1,28),(1,2,23),(1,3,22),(1,4,20),(1,5,19),(1,6,18),(1,8,17),(1,9,16),(1,11,15),(1,12,13)]
theorem bridgeShapes32_member : bridgeShapes32 ∈ candidates 32 10 := by
  unfold bridgeShapes32 candidates
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  decide +kernel
theorem witness32_bridge : ∃ R ∈ candidates 32 10, R.toFinset = tenWitness32.image shape ∧ R.length = 10 ∧ R.Nodup ∧ packingSearch 32 R = true := by
  have he : bridgeShapes32.toFinset = tenWitness32.image shape := by decide +kernel
  exact ⟨bridgeShapes32,bridgeShapes32_member,he,by decide +kernel,by decide +kernel,packingSearch_of_tiling tenWitness32_is_tiling he⟩
#print axioms witness32_bridge
def bridgeShapes33 : List Shape := [(1,1,28),(1,2,23),(1,3,21),(1,5,20),(1,6,19),(1,7,18),(1,8,17),(1,9,16),(1,10,15),(1,13,14)]
theorem bridgeShapes33_member : bridgeShapes33 ∈ candidates 33 10 := by
  unfold bridgeShapes33 candidates
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  apply chooseCandidates_mem_cons (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  decide +kernel
theorem witness33_bridge : ∃ R ∈ candidates 33 10, R.toFinset = tenWitness33.image shape ∧ R.length = 10 ∧ R.Nodup ∧ packingSearch 33 R = true := by
  have he : bridgeShapes33.toFinset = tenWitness33.image shape := by decide +kernel
  exact ⟨bridgeShapes33,bridgeShapes33_member,he,by decide +kernel,by decide +kernel,packingSearch_of_tiling tenWitness33_is_tiling he⟩
#print axioms witness33_bridge
end AstraSquares.Exact

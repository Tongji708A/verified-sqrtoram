/-!
Hit→Dummy / Miss→Real physical slot distinctness.

Zahur, Wang, and Chan (EUROCRYPT 2016) place a miss on the real logical slot
and a later shelter hit on a dummy slot past the address space. Those two
physical addresses are distinct.
-/

namespace VerifiedSqrtORAM.FreshDummySlotTouchOnceInvariant

/-- Physical address of one Sqrt-ORAM lookup.

A shelter hit reads the dummy region `N + dummyStep`. A miss reads the real
logical index. -/
def physicalLookup (N : Nat) (inShelter : Bool) (logicalIdx dummyStep : Nat) : Nat :=
  if inShelter then N + dummyStep else logicalIdx

/-- A miss reads the real logical index. -/
theorem physicalLookup_miss (N logicalIdx dummyStep : Nat) :
    physicalLookup N false logicalIdx dummyStep = logicalIdx := by
  unfold physicalLookup
  rfl

/-- A shelter hit reads the dummy slot past the address space. -/
theorem physicalLookup_hit (N logicalIdx dummyStep : Nat) :
    physicalLookup N true logicalIdx dummyStep = N + dummyStep := by
  unfold physicalLookup
  rfl

/-- A miss on `idx` and the next shelter dummy step occupy different slots. -/
theorem repeated_access_reads_disjoint_dummy_slot_from_initial_miss
    (N idx : Nat) (h : idx < N) :
    physicalLookup N false idx 0 ≠ physicalLookup N true idx 1 := by
  unfold physicalLookup
  simp
  omega

end VerifiedSqrtORAM.FreshDummySlotTouchOnceInvariant

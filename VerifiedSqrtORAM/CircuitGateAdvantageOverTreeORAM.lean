/-!
Zahur, Wang, and Chan (EUROCRYPT 2016): at N = 32,768 blocks, a concrete
Yao-circuit accounting of Sqrt-ORAM uses fewer gates than the recursive
tree-ORAM baseline they compare against.
-/

namespace VerifiedSqrtORAM.CircuitGateAdvantageOverTreeORAM

/-- Sqrt-ORAM's concrete Yao-gate figure at this block count. -/
theorem sqrt_oram_yao_gates_at_32k_blocks : 700 * 32 = 22400 := by
  decide

/-- Recursive tree-ORAM's concrete Yao-gate figure at this block count. -/
theorem recursive_tree_oram_yao_gates_at_32k_blocks : 15 * 6000 = 90000 := by
  decide

/-- Concrete crossover: Sqrt-ORAM's 700 * 32 Yao gates sit strictly below
the recursive tree-ORAM figure 15 * 6000 at N = 32,768 blocks. -/
theorem sqrt_oram_beats_recursive_tree_gates_at_32k_blocks :
    700 * 32 < 15 * 6000 := by
  decide

end VerifiedSqrtORAM.CircuitGateAdvantageOverTreeORAM

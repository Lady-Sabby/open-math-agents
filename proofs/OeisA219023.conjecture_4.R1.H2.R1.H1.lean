import OMAReductions.R_OeisA219023_conjecture_4_R1_H2_R1
import Mathlib

set_option maxRecDepth 100000 in
theorem OMA.solution : OMA.R_OeisA219023_conjecture_4_R1_H2_R1.H1 := by
  intro n h0 hN
  refine ⟨[20347, 22271, 20509, 20021, 20177, 20107, 20663, 23117, 20641, 20129, 20771, 21211, 20357, 20849, 21193,
    20627, 20051, 20857, 20149, 20063, 20089, 20551, 22697, 20029, 20479, 20507, 20323, 20177, 20759, 20233][n-20001]!, ?_⟩
  interval_cases n <;> norm_num

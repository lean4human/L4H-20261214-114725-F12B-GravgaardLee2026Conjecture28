-- trureturing-ref: 4180091953eec0634b66744bd54bc841433bfea5
import Target
import D5.S1.Depth.ContinuedFractions.GravgaardLeeZeroResidue

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ D5.S1.Depth.ContinuedFractions.GravgaardLeeZeroResidue.claim
  exact D5.S1.Depth.ContinuedFractions.GravgaardLeeZeroResidue.result

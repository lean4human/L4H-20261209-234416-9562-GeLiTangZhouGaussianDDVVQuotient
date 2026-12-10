-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Geometry.DDVV.GaussianDDVVComplexRepresentation

open D5.S3.Geometry.DDVV.GaussianDDVV
open D5.S3.Geometry.DDVV.GaussianDDVVComplexRepresentation

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n m hn hm σ hσ
  exact ⟨@goe_expectation n m hn hm σ hσ,
    @gue_expectation n m hn hm σ hσ,
    @gse_expectation n m hn hm σ hσ,
    @gse_complex_expectation n m hn hm σ hσ⟩

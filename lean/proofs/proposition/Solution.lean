-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.Algebra.CyclicYangBaxterPauliRigidityRefutation

open D5.S3.Observer.WindowRegister

private theorem galindoRowell_shift_eq (d : ℕ) [NeZero d] :
    shiftMatrix d = GalindoRowellPauli.shift d := by
  apply Matrix.ext
  intro i j
  have hPower : shiftMatrix d ^ (1 : ℕ) = (shiftPerm d ^ (1 : ℕ)).permMatrix ℂ := by
    simp only [pow_one, shiftMatrix_eq_permMatrix]
  have hEntry :
      (shiftMatrix d ^ (1 : ℕ)) i j = if i - j = ((1 : ℕ) : ZMod d) then 1 else 0 := by
    rw [hPower]
    simp only [Equiv.Perm.permMatrix, PEquiv.toMatrix_apply,
      Equiv.toPEquiv_apply, Option.mem_def, shiftPerm_pow_apply]
    congr 1
    apply propext
    simp only [Option.some.injEq]
    constructor <;> intro h <;> linear_combination h
  simpa only [GalindoRowellPauli.shift, pow_one, Nat.cast_one] using hEntry

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  have h := D5.S3.Quantum.Algebra.CyclicYangBaxterPauliRigidityRefutation.result
  simp only [D5.S3.Quantum.Algebra.CyclicYangBaxterPauliRigidityRefutation.claim,
    D5.S3.Quantum.Algebra.CyclicYangBaxterPauliRigidityRefutation.R,
    D5.S3.Quantum.Algebra.CyclicYangBaxterPauliRigidityRefutation.P,
    galindoRowell_shift_eq] at h
  exact h

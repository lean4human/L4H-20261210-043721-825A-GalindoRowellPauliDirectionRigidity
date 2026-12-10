import Mathlib

open scoped BigOperators Kronecker
open Matrix

/-- Matrix rows index outputs and columns index inputs. -/
noncomputable def GalindoRowellPauli.shift (d : ℕ) :
    Matrix (ZMod d) (ZMod d) ℂ :=
  fun i j => if i - j = 1 then 1 else 0

noncomputable def GalindoRowellPauli.clock (w : ℂ) (d : ℕ) :
    Matrix (ZMod d) (ZMod d) ℂ :=
  Matrix.diagonal fun j => w ^ j.val

noncomputable def GalindoRowellPauli.direction {d : ℕ} [NeZero d]
    (w : ℂ) (α : (ZMod d)ˣ) :
    Matrix (ZMod d × ZMod d) (ZMod d × ZMod d) ℂ :=
  GalindoRowellPauli.shift d ⊗ₖ
    (GalindoRowellPauli.clock w d ^ (α : ZMod d).val)

noncomputable def GalindoRowellPauli.operator {d : ℕ} [NeZero d]
    (w : ℂ) (α : (ZMod d)ˣ) (a : ZMod d → ℂ) :
    Matrix (ZMod d × ZMod d) (ZMod d × ZMod d) ℂ :=
  ∑ t : ZMod d, a t • GalindoRowellPauli.direction w α ^ t.val

def GalindoRowellPauli.braidYBE {d : ℕ} [NeZero d]
    (r : Matrix (ZMod d × ZMod d) (ZMod d × ZMod d) ℂ) : Prop :=
  let left := Matrix.reindex (Equiv.prodAssoc _ _ _) (Equiv.prodAssoc _ _ _)
    (r ⊗ₖ (1 : Matrix (ZMod d) (ZMod d) ℂ))
  let right := (1 : Matrix (ZMod d) (ZMod d) ℂ) ⊗ₖ r
  left * right * left = right * left * right

def GalindoRowellPauli.projectivelyUnitary {d : ℕ} [NeZero d]
    (r : Matrix (ZMod d × ZMod d) (ZMod d × ZMod d) ℂ) : Prop :=
  ∃ c : ℂ, c ≠ 0 ∧ c • r ∈ Matrix.unitaryGroup _ ℂ

/-- Galindo–Rowell Conjecture 10.6, arXiv:2608.16865v1, p. 43. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, ∀ hd : 2 ≤ d, ¬ 4 ∣ d →
    letI : NeZero d := ⟨by omega⟩
    ∀ w : ℂ, IsPrimitiveRoot w d → ∀ α : (ZMod d)ˣ, ∀ a : ZMod d → ℂ,
      a 0 = 1 → (∀ t, ‖a t‖ = 1) →
      GalindoRowellPauli.braidYBE (GalindoRowellPauli.operator w α a) →
      GalindoRowellPauli.projectivelyUnitary (GalindoRowellPauli.operator w α a) →
      ∃ ε : ZMod d, (ε = 1 ∨ ε = -1) ∧
        ∀ s t, a (s + t) = a s * a t * w ^ (ε * (α : ZMod d) * s * t).val

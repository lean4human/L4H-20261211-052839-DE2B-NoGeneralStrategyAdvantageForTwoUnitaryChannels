import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (d k : ℕ), 0 < d → 0 < k →
  ∀ (U : Fin 2 → Matrix (Fin d) (Fin d) ℂ) (p : Fin 2 → ℝ),
  let SlotIndex := Fin d × Fin d
  let Wire := Fin k × Bool
  let JointIndex := Wire → Fin d
  let Tester := Fin 2 → Matrix JointIndex JointIndex ℂ
  let positive {ι : Type} [Fintype ι] (A : Matrix ι ι ℂ) : Prop :=
    (∀ x y, A x y = star (A y x)) ∧
    ∀ v : ι → ℂ,
      0 ≤ (Finset.univ.sum fun x : ι =>
        Finset.univ.sum fun y : ι => star (v x) * A x y * v y).re
  let unitary (V : Matrix (Fin d) (Fin d) ℂ) : Prop :=
    ∀ x y : Fin d,
      (Finset.univ.sum fun a : Fin d => V x a * star (V y a)) =
        (if x = y then 1 else 0)
  let choi (V : Matrix (Fin d) (Fin d) ℂ) : Matrix SlotIndex SlotIndex ℂ :=
    fun x y => V x.2 x.1 * star (V y.2 y.1)
  let isChannel (C : Matrix SlotIndex SlotIndex ℂ) : Prop :=
    positive C ∧
    ∀ x y : Fin d,
      (Finset.univ.sum fun a : Fin d => C (x, a) (y, a)) =
        (if x = y then 1 else 0)
  let tensor (C : Fin k → Matrix SlotIndex SlotIndex ℂ) : Matrix JointIndex JointIndex ℂ :=
    fun x y => Finset.univ.prod fun j : Fin k =>
      C j (x (j, false), x (j, true)) (y (j, false), y (j, true))
  let traceProduct (A B : Matrix JointIndex JointIndex ℂ) : ℂ :=
    Finset.univ.sum fun x : JointIndex =>
      Finset.univ.sum fun y : JointIndex => A x y * B y x
  let total (T : Tester) : Matrix JointIndex JointIndex ℂ :=
    fun x y => Finset.univ.sum fun i : Fin 2 => T i x y
  let validGeneral (T : Tester) : Prop :=
    (∀ i, positive (T i)) ∧
    ∀ C : Fin k → Matrix SlotIndex SlotIndex ℂ,
      (∀ j, isChannel (C j)) → traceProduct (total T) (tensor C) = 1
  let replaceWire (w : Wire) (A : Matrix JointIndex JointIndex ℂ) :
      Matrix JointIndex JointIndex ℂ :=
    fun x y =>
      if x w = y w then
        (Finset.univ.sum fun a : Fin d =>
          A (fun t => if t = w then a else x t) (fun t => if t = w then a else y t)) /
          (d : ℂ)
      else 0
  let replaceLaterSlots (r : Fin k) (A : Matrix JointIndex JointIndex ℂ) :
      Matrix JointIndex JointIndex ℂ :=
    (List.ofFn (fun j : Fin k => j)).foldl
      (fun B j => if r < j then replaceWire (j, true) (replaceWire (j, false) B) else B) A
  let validSequential (T : Tester) : Prop :=
    let W := total T
    (∀ i, positive (T i)) ∧
    (Finset.univ.sum fun x : JointIndex => W x x) = (d : ℂ) ^ k ∧
    ∀ r : Fin k,
      let reduced := replaceLaterSlots r W
      replaceWire (r, true) reduced = reduced
  let success (T : Tester) : ℝ :=
    Finset.univ.sum fun i : Fin 2 =>
      p i * (traceProduct (T i) (tensor (fun _ => choi (U i)))).re
  (∀ i, unitary (U i)) → choi (U 0) ≠ choi (U 1) →
  (∀ i, 0 ≤ p i) → Finset.univ.sum p = 1 →
  sSup {s : ℝ | ∃ T : Tester, validGeneral T ∧ s = success T} =
    sSup {s : ℝ | ∃ T : Tester, validSequential T ∧ s = success T}

import Mathlib

def wishpool_target_prop : Prop :=
  let IsPermutation (p : List ℕ) : Prop :=
    p.Nodup ∧ ∀ value ∈ p, 1 ≤ value ∧ value ≤ p.length
  let IsFerrers (n : ℕ) (board : Fin n → Fin n → Prop) : Prop :=
    ∀ x y x' y' : Fin n, x' ≤ x → y' ≤ y → board x y → board x' y'
  let Contains (n : ℕ) (board : Fin n → Fin n → Prop)
      (placement : Equiv.Perm (Fin n)) (p : List ℕ) : Prop :=
    ∃ columns : Fin p.length ↪o Fin n,
      (∀ i j : Fin p.length,
        p.get i < p.get j ↔ placement (columns i) < placement (columns j)) ∧
      (∀ i j : Fin p.length, board (columns i) (placement (columns j)))
  let AvoidanceCount (n : ℕ) (board : Fin n → Fin n → Prop) (p : List ℕ) : ℕ :=
    Nat.card {placement : Equiv.Perm (Fin n) //
      (∀ x : Fin n, board x (placement x)) ∧ ¬ Contains n board placement p}
  let ShapeWilfEquivalent (p q : List ℕ) : Prop :=
    ∀ (n : ℕ) (board : Fin n → Fin n → Prop),
      IsFerrers n board → AvoidanceCount n board p = AvoidanceCount n board q
  let DirectSum (p suffix : List ℕ) : List ℕ :=
    p ++ suffix.map (fun value => p.length + value)
  let Increasing (k : ℕ) : List ℕ :=
    (List.range k).map Nat.succ
  let GeneratingStep (p q : List ℕ) : Prop :=
    ∃ suffix : List ℕ, IsPermutation suffix ∧
      ((∃ k : ℕ, 1 ≤ k ∧
        p = DirectSum (Increasing k).reverse suffix ∧
        q = DirectSum (Increasing k) suffix) ∨
        (p = DirectSum [2, 3, 1] suffix ∧ q = DirectSum [3, 1, 2] suffix))
  ∀ p q : List ℕ, IsPermutation p → IsPermutation q →
    ShapeWilfEquivalent p q → Relation.EqvGen GeneratingStep p q

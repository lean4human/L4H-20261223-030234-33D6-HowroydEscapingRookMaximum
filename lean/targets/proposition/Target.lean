import Mathlib.Data.Finset.Card
import Mathlib.Logic.Relation

abbrev EscapeCell (n : ℕ) := Fin n × Fin n

def escapeAdjacent {n : ℕ} (p q : EscapeCell n) : Prop :=
  (p.1 = q.1 ∧ (p.2.val + 1 = q.2.val ∨ q.2.val + 1 = p.2.val)) ∨
  (p.2 = q.2 ∧ (p.1.val + 1 = q.1.val ∨ q.1.val + 1 = p.1.val))

def escapeEdge {n : ℕ} (p : EscapeCell n) : Prop :=
  p.1.val = 0 ∨ p.2.val = 0 ∨ p.1.val + 1 = n ∨ p.2.val + 1 = n

def escapeLegal {n : ℕ} (s : Finset (EscapeCell n)) : Prop :=
  ∀ p ∈ s, ∃ q : EscapeCell n, escapeEdge q ∧
    Relation.ReflTransGen (fun x y => escapeAdjacent x y ∧ y ∉ s) p q

def escapeMaximum (n m : ℕ) : Prop :=
  (∃ s : Finset (EscapeCell n), escapeLegal s ∧ s.card = m) ∧
    ∀ t : Finset (EscapeCell n), escapeLegal t → t.card ≤ m

def escapePrediction (n : ℕ) : ℕ :=
  let k := n / 3
  if n % 3 = 0 then 2 * k * (3 * k + 1)
  else if n % 3 = 1 then 6 * k ^ 2 + 6 * k + 1
  else (2 * k + 1) * (3 * k + 4)

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n → escapeMaximum n (escapePrediction n)

import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.Combinatorics.SimpleGraph.Star

def wishpoolCentralEdgesCenter (X : Type) [MetricSpace X] : Set ℝ :=
  {t | 0 ≤ t ∧ ∀ p : X, ∃ y : X, dist y p = t}

def wishpoolCentralEdgesCentralGraph (X : Type) [MetricSpace X] : SimpleGraph X :=
  SimpleGraph.fromRel fun u v => dist u v ∈ wishpoolCentralEdgesCenter X

noncomputable def wishpoolCentralEdgesDiametricalGraph (X : Type) [MetricSpace X] :
    SimpleGraph X :=
  SimpleGraph.fromRel fun u v => dist u v = Metric.diam (Set.univ : Set X)

def wishpoolCentralEdgesConditionI (X : Type) [MetricSpace X] : Prop :=
  ∃ (A B : Set X) (a : A) (b : B),
    Disjoint A B ∧ A ∪ B = Set.univ ∧ min (Nat.card A) (Nat.card B) = 2 ∧
    wishpoolCentralEdgesDiametricalGraph X =
      (completeBipartiteGraph A B).map
        (Sum.elim (fun x : A => (x : X)) (fun x : B => (x : X))) ∧
    wishpoolCentralEdgesCentralGraph X = wishpoolCentralEdgesDiametricalGraph X ⊔
      (SimpleGraph.starGraph a).map (fun x : A => (x : X)) ⊔
      (SimpleGraph.starGraph b).map (fun x : B => (x : X))

def wishpool_target_prop : Prop :=
  ∀ (X : Type) [Fintype X] [MetricSpace X],
    IsUltrametricDist X → 4 ≤ Fintype.card X → Nat.card (wishpoolCentralEdgesCenter X) = 3 →
    (wishpoolCentralEdgesConditionI X ↔
      ∀ (Y : Type) [Fintype Y] [MetricSpace Y],
        Nat.card (wishpoolCentralEdgesCenter Y) = 3 → Fintype.card Y = Fintype.card X →
        Nat.card (wishpoolCentralEdgesCentralGraph X).edgeSet ≤
          Nat.card (wishpoolCentralEdgesCentralGraph Y).edgeSet)

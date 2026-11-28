module

/-
RegistryChallenge.lean — standalone Palomar registry Challenge module for
"The Cranston–Li–Su–Wang–Xu (2026) conjecture is true" (version 2.00).

Contains only the definitions from `EulerFlow/Defs/Graph.lean` and
`EulerFlow/Defs/Constructions.lean` (`Tcyc`) needed to state the paper's four
distinct headline theorems (`thm_1_1_a`, `thm_1_1_b`, `thm_2_2`, `thm_2_4`).

Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0; see LICENSE.
-/

public import Mathlib.Algebra.Group.Even
public import Mathlib.Algebra.Order.Group.Abs
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Data.ZMod.Defs

@[expose] public section
set_option backward.proofsInPublic true

namespace EulerFlow

open Finset

/-- A finite multigraph (loops and parallel edges are allowed). Every edge `e`
has a fixed reference direction from `src e` to `tgt e`. -/
structure MGraph (V E : Type) where
  src : E → V
  tgt : E → V

namespace MGraph

variable {V E : Type} (G : MGraph V E)

/-- The vertex of the end `i`. -/
def endVertex (i : E × Bool) : V := if i.2 then G.tgt i.1 else G.src i.1

/-- The vertex that the dart `d` leaves (through the end `d`). -/
def dartTail (d : E × Bool) : V := G.endVertex d

/-- The vertex that the dart `d` enters (through the end `(d.1, !d.2)`). -/
def dartHead (d : E × Bool) : V := G.endVertex (d.1, !d.2)

section Finite

variable [Fintype E] [DecidableEq V]

/-- The degree of `v` is the number of ends at `v`; a loop counts twice. -/
def degree (v : V) : ℕ := (univ.filter fun i : E × Bool => G.endVertex i = v).card

/-- `G` is even: every vertex has even degree. -/
def IsEven : Prop := ∀ v, Even (G.degree v)

/-- The flow condition for a map `x : E → M` into an abelian group: at every
vertex, the sum of `x` over outgoing edges equals the sum over incoming edges. -/
def IsFlow {M : Type} [AddCommGroup M] (x : E → M) : Prop :=
  ∀ v, ∑ e ∈ univ.filter (fun e => G.src e = v), x e = ∑ e ∈ univ.filter (fun e => G.tgt e = v), x e

/-- A flow all of whose values lie in the set `I`. -/
def IsIFlow {M : Type} [AddCommGroup M] (I : Set M) (x : E → M) : Prop :=
  G.IsFlow x ∧ ∀ e, x e ∈ I

/-- A nowhere-zero `A`-flow: `f(e) ≠ 0` for every edge `e`. -/
def IsNZFlow {A : Type} [AddCommGroup A] (f : E → A) : Prop := G.IsIFlow {x | x ≠ 0} f

end Finite

/-- A directed cycle: a cyclic list of darts whose consecutive heads and tails
meet, with no repeated edges and no repeated tail vertices. -/
structure DirCycle where
  darts : List (E × Bool)
  ne_nil : darts ≠ []
  chain : darts.IsChain (fun d d' => G.dartHead d = G.dartTail d')
  closes : G.dartHead (darts.getLast ne_nil) = G.dartTail (darts.head ne_nil)
  edges_nodup : (darts.map Prod.fst).Nodup
  tails_nodup : (darts.map G.dartTail).Nodup

section Steps

variable [DecidableEq E]

/-- `χ_Q`: `1` if `Q` passes `e` in its reference direction, `-1` if `Q` passes
`e` in the other direction, and `0` if `e` is not on `Q`. -/
def DirCycle.chi {G : MGraph V E} (Q : G.DirCycle) (e : E) : ℤ :=
  if (e, false) ∈ Q.darts then 1 else if (e, true) ∈ Q.darts then -1 else 0

variable [Fintype E] [DecidableEq V]

/-- The step graph on `I`-flows with step values in `T`: two `I`-flows are
adjacent if they differ by a step `t χ_Q` with a directed cycle `Q` and
`t ∈ T`, `t ≠ 0`. -/
def stepGraph {A : Type} [AddCommGroup A] (I T : Set A) : SimpleGraph {f : E → A // G.IsIFlow I f} :=
  SimpleGraph.fromRel fun f f' =>
    ∃ Q : G.DirCycle, ∃ t ∈ T, t ≠ 0 ∧ f'.1 = f.1 + fun e => Q.chi e • t

/-- The graph `𝓕(G, A)`: nowhere-zero `A`-flows, adjacent when they differ by a step. -/
def flowGraph (A : Type) [AddCommGroup A] : SimpleGraph {f : E → A // G.IsNZFlow f} :=
  G.stepGraph {x | x ≠ 0} {x | x ≠ 0}

/-- `G` is `A`-flow-connected: `𝓕(G, A)` is connected (at most one vertex counts as connected). -/
def FlowConnected (A : Type) [AddCommGroup A] : Prop := (G.flowGraph A).Preconnected

/-- The graph of nowhere-zero `A`-flows with `T`-steps. -/
def tStepGraph {A : Type} [AddCommGroup A] (T : Set A) : SimpleGraph {f : E → A // G.IsNZFlow f} :=
  G.stepGraph {x | x ≠ 0} T

end Steps

end MGraph

/-- The values allowed for an integer `k`-flow: `1 ≤ |F(e)| ≤ k - 1`. -/
def Ik (k : ℤ) : Set ℤ := {x | 1 ≤ |x| ∧ |x| ≤ k - 1}

namespace MGraph

variable {V E : Type} (G : MGraph V E) [Fintype E] [DecidableEq E] [DecidableEq V]

/-- `𝓕(G, k)`: the integer `k`-flows, adjacent when they differ by `λ χ_Q` with
a directed cycle `Q` and an integer `λ ≠ 0`. -/
def kFlowGraph (k : ℤ) : SimpleGraph {F : E → ℤ // G.IsIFlow (Ik k) F} :=
  G.stepGraph (Ik k) {x | x ≠ 0}

/-- `G` is `k`-flow-connected. -/
def KFlowConnected (k : ℤ) : Prop := (G.kFlowGraph k).Preconnected

end MGraph

/-- The step values `{1, -1, 2, -2}` in `ℤ_m` (Theorem 2.4). -/
def Tcyc (m : ℕ) : Set (ZMod m) := {1, -1, 2, -2}

section HeadlineStatements

open MGraph

variable {V E : Type} [Fintype V] [Fintype E] [DecidableEq V] [DecidableEq E]

/-- Theorem 2.2: an even graph with maximum degree at most `4` is `A`-flow-connected
for every finite abelian group `A`. -/
theorem thm_2_2 (A : Type) [AddCommGroup A] [Fintype A] (G : MGraph V E) (hev : G.IsEven)
    (hdeg : ∀ v, G.degree v ≤ 4) : G.FlowConnected A := by sorry

/-- Theorem 2.4: for every integer `m ≥ 4`, any two nowhere-zero `ℤ_m`-flows of
an even graph are joined by steps with values in `{1, -1, 2, -2}`. -/
theorem thm_2_4 (m : ℕ) (hm : 4 ≤ m) (G : MGraph V E) (hev : G.IsEven) :
    (G.tStepGraph (Tcyc m)).Preconnected := by sorry

/-- Theorem 1.1 (a): an even graph is `A`-flow-connected for every finite abelian
group `A` with `|A| ≥ 4`. -/
theorem thm_1_1_a (G : MGraph V E) (hev : G.IsEven) (A : Type) [AddCommGroup A] [Fintype A]
    (hA : 4 ≤ Fintype.card A) : G.FlowConnected A := by sorry

/-- Theorem 1.1 (b): an even graph is `k`-flow-connected for every integer `k ≥ 4`. -/
theorem thm_1_1_b (G : MGraph V E) (hev : G.IsEven) (k : ℕ) (hk : 4 ≤ k) :
    G.KFlowConnected k := by sorry

end HeadlineStatements

end EulerFlow

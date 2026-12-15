import Lean

/- Core Lean candidate. No custom axioms, sorry, or native_decide.
   Run: lean ShadowPuppets.lean
   The audit at the end is part of the requested certification. -/
namespace ShadowPuppets

def Recovers {D S Y : Type} (o : D → S) (q : D → Y) :=
  ∃ r : S → Y, ∀ d, r (o d) = q d

theorem collision_no_recovery {D S Y : Type} (o : D → S) (q : D → Y)
    (x y : D) (ho : o x = o y) (hq : q x ≠ q y) :
    ¬ Recovers o q := by
  intro h
  obtain ⟨r, hr⟩ := h
  apply hq
  calc
    q x = r (o x) := (hr x).symm
    _ = r (o y) := congrArg r ho
    _ = q y := hr y

theorem section_recovers {D S Y : Type} (o : D → S) (q : D → Y)
    (pick : S → D) (hs : ∀ s, o (pick s) = s)
    (hf : ∀ x y, o x = o y → q x = q y) : Recovers o q := by
  exact ⟨fun s => q (pick s), fun d => hf (pick (o d)) d (hs (o d))⟩

theorem collision_survives_compression {D S T Y : Type}
    (o : D → S) (q : D → Y) (c : S → T) (x y : D)
    (ho : o x = o y) (hq : q x ≠ q y) : ¬ Recovers (c ∘ o) q :=
  collision_no_recovery (c ∘ o) q x y (congrArg c ho) hq

theorem injective_recoding_preserves_fibres {D S T : Type}
    (o : D → S) (c : S → T) (hc : ∀ a b, c a = c b → a = b)
    (x y : D) : c (o x) = c (o y) ↔ o x = o y :=
  ⟨fun h => hc _ _ h, congrArg c⟩

-- A witnessed treatment/association can coincide with survival in all
-- three causal models, while the unobserved comparison differs.
def benefitMargin (a : Bool) : Nat := if a then 1 else 0
def neutralMargin (_ : Bool) : Nat := 1
def harmfulMargin (a : Bool) : Nat := if a then 1 else 2

theorem same_survivor_different_counterfactual :
    benefitMargin true = neutralMargin true ∧
    neutralMargin true = harmfulMargin true ∧
    benefitMargin false < benefitMargin true ∧
    neutralMargin false = neutralMargin true ∧
    harmfulMargin true < harmfulMargin false := by
  decide

-- Four disjoint membership alternatives, constructive for decidable sets.
theorem four_classes {E : Type} (a v : E → Bool) (e : E) :
    (a e = true ∧ v e = true) ∨ (a e = false ∧ v e = true) ∨
    (a e = true ∧ v e = false) ∨ (a e = false ∧ v e = false) := by
  cases ha : a e <;> cases hv : v e <;> simp [ha, hv]

inductive Reach {S : Type} (edge : S → S → Prop) : S → S → Prop
  | refl (s : S) : Reach edge s s
  | step {a b c : S} : Reach edge a b → edge b c → Reach edge a c

theorem reach_mono {S : Type} {e f : S → S → Prop}
    (inc : ∀ a b, e a b → f a b) {s t : S}
    (p : Reach e s t) : Reach f s t := by
  induction p with
  | refl x => exact Reach.refl x
  | step path edge ih => exact Reach.step ih (inc _ _ edge)

theorem closed_region_no_exit {S : Type} {e : S → S → Prop} (R : S → Prop)
    (closed : ∀ a b, R a → e a b → R b) {s t : S}
    (hs : R s) (p : Reach e s t) : R t := by
  induction p with
  | refl x => exact hs
  | step path edge ih => exact closed _ _ ih edge

theorem safe_restriction {S : Type} (e : S → S → Prop) (V : S → Prop)
    {s t : S} (hs : V s)
    (p : Reach (fun a b => e a b ∧ V b) s t) : V t :=
  closed_region_no_exit V (fun _ _ _ h => h.2) hs p

-- Same observation at each stage is propagated by deterministic rehearsal.
def evolve {S : Type} (step : S → S) (s : S) : Nat → S
  | 0 => s
  | n+1 => step (evolve step s n)

theorem trace_indistinguishable {X Y O : Type}
    (f : X → X) (g : Y → Y) (ox : X → O) (oy : Y → O)
    (R : X → Y → Prop) (x : X) (y : Y)
    (h0 : R x y)
    (step : ∀ a b, R a b → R (f a) (g b))
    (obs : ∀ a b, R a b → ox a = oy b) :
    ∀ n, ox (evolve f x n) = oy (evolve g y n) := by
  have h : ∀ n, R (evolve f x n) (evolve g y n) := by
    intro n
    induction n with
    | zero => exact h0
    | succ n ih => exact step _ _ ih
  exact fun n => obs _ _ (h n)

-- A local objective can improve while an explicitly independent
-- alternative-action reserve is depleted.
def reserve (B t : Nat) : Nat := B - t
def proxy (t : Nat) : Nat := t

theorem proxy_increases_reserve_decreases (B t : Nat) (h : t < B) :
    proxy t < proxy (t+1) ∧ reserve B (t+1) < reserve B t := by
  unfold proxy reserve
  omega

theorem capture_at_budget (B : Nat) : reserve B B = 0 := by
  simp [reserve]

theorem preservation_control (B : Nat) (h : 0 < B) :
    0 < reserve B 0 := by
  simpa [reserve] using h

-- Contextual comparison: a reversal has no logical inconsistency.
def localValue (context action : Bool) : Nat :=
  if context = action then 1 else 0

theorem transport_reversal :
    localValue true true > localValue true false ∧
    localValue false true < localValue false false := by decide

-- The lexicon's history distinction can be structural without
-- making any assumption about whether the history is felt.
theorem same_mark_distinct_history :
    ¬ Recovers (fun x : Bool × Bool => x.1) (fun x => x.2) :=
  collision_no_recovery (fun x : Bool × Bool => x.1) (fun x => x.2)
    (false, false) (false, true) rfl (by decide)

-- A protected corrective route stays reachable in an enlarged graph.
theorem protected_route {S : Type} (e extra : S → S → Prop)
    {s t : S} (p : Reach e s t) :
    Reach (fun a b => e a b ∨ extra a b) s t :=
  reach_mono (fun _ _ h => Or.inl h) p

-- Operational semantics descends to the registry exactly when
-- every admitted action preserves its observation equivalence.
theorem quotient_step_with_section {D S A : Type}
    (o : D → S) (step : A → D → D) (pick : S → D)
    (hs : ∀ s, o (pick s) = s)
    (hcompat : ∀ a x y, o x = o y → o (step a x) = o (step a y)) :
    ∃ sim : A → S → S, ∀ a x, sim a (o x) = o (step a x) := by
  exact ⟨fun a s => o (step a (pick s)),
    fun a x => hcompat a (pick (o x)) x (hs (o x))⟩

theorem quotient_step_obstruction {D S A : Type}
    (o : D → S) (step : A → D → D) (a : A) (x y : D)
    (same : o x = o y) (different : o (step a x) ≠ o (step a y)) :
    ¬ (∃ sim : A → S → S, ∀ b d, sim b (o d) = o (step b d)) := by
  intro h
  obtain ⟨sim, hs⟩ := h
  apply different
  calc
    o (step a x) = sim a (o x) := (hs a x).symm
    _ = sim a (o y) := congrArg (sim a) same
    _ = o (step a y) := hs a y

def netPull (x : Nat × Nat) : Int := Int.ofNat x.1 - Int.ofNat x.2
def totalPull (x : Nat × Nat) : Nat := x.1 + x.2

theorem net_loses_intensity :
    ¬ Recovers netPull totalPull :=
  collision_no_recovery netPull totalPull (0,0) (1,1) (by decide) (by decide)

-- Identical marks can have different weights after attention changes.
def salience (w m : Nat × Nat) : Nat := w.1 * m.1 + w.2 * m.2
theorem reweighting_distinguishes :
    salience (1,0) (1,0) = salience (1,0) (1,1) ∧
    salience (1,1) (1,0) ≠ salience (1,1) (1,1) := by decide

end ShadowPuppets

#print axioms ShadowPuppets.collision_no_recovery
#print axioms ShadowPuppets.section_recovers
#print axioms ShadowPuppets.collision_survives_compression
#print axioms ShadowPuppets.injective_recoding_preserves_fibres
#print axioms ShadowPuppets.same_survivor_different_counterfactual
#print axioms ShadowPuppets.four_classes
#print axioms ShadowPuppets.reach_mono
#print axioms ShadowPuppets.closed_region_no_exit
#print axioms ShadowPuppets.safe_restriction
#print axioms ShadowPuppets.trace_indistinguishable
#print axioms ShadowPuppets.proxy_increases_reserve_decreases
#print axioms ShadowPuppets.capture_at_budget
#print axioms ShadowPuppets.preservation_control
#print axioms ShadowPuppets.transport_reversal
#print axioms ShadowPuppets.same_mark_distinct_history
#print axioms ShadowPuppets.protected_route

#print axioms ShadowPuppets.quotient_step_with_section
#print axioms ShadowPuppets.quotient_step_obstruction
#print axioms ShadowPuppets.net_loses_intensity
#print axioms ShadowPuppets.reweighting_distinguishes

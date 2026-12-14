import Init

namespace ThreatSeam

-- T1/T4: the post-event or public observation need not recover its target.
theorem collision_forbids_recovery {D S Y : Type}
    (o : D → S) (q : D → Y) (x y : D)
    (ho : o x = o y) (hq : q x ≠ q y) :
    ¬ ∃ r : S → Y, ∀ d, r (o d) = q d := by
  intro h
  obtain ⟨r, hr⟩ := h
  exact hq ((hr x).symm.trans ((congrArg r ho).trans (hr y)))

-- T2: finite-horizon viability, including zero-step continuations.
def Viable {X : Type} (E : X → X → Prop) (V : X → Prop) :
    Nat → X → Prop
  | 0, x => V x
  | n + 1, x => V x ∧ ∃ y, E x y ∧ Viable E V n y

theorem restriction_shrinks_viability {X : Type}
    (E F : X → X → Prop) (V W : X → Prop)
    (he : ∀ x y, F x y → E x y)
    (hv : ∀ x, W x → V x)
    (n : Nat) : ∀ x, Viable F W n x → Viable E V n x := by
  induction n with
  | zero =>
    intro x hx
    exact hv x hx
  | succ n ih =>
    intro x hx
    obtain ⟨hw, y, hF, hnext⟩ := hx
    exact ⟨hv x hw, y, he x y hF, ih y hnext⟩

-- T3: the explicit finite graph admits an indefinitely extensible successor.
inductive St where
  | prior | changed | new
  deriving DecidableEq

def V : St → Prop
  | .prior => False
  | .changed => True
  | .new => True

def E (x y : St) : Prop :=
  (x = .changed ∧ y = .new) ∨ (x = .new ∧ y = .new)

theorem new_viable (n : Nat) : Viable E V n St.new := by
  induction n with
  | zero => exact True.intro
  | succ n ih =>
    exact ⟨True.intro, St.new, Or.inr ⟨rfl, rfl⟩, ih⟩

theorem changed_viable (n : Nat) : Viable E V n St.changed := by
  cases n with
  | zero => exact True.intro
  | succ n =>
    exact ⟨True.intro, St.new, Or.inl ⟨rfl, rfl⟩, new_viable n⟩

theorem empty_edges_no_successor {X : Type} (V : X → Prop) (x : X) :
    ¬ Viable (fun _ _ => False) V 1 x := by
  intro h
  obtain ⟨_, _, hfalse, _⟩ := h
  exact hfalse

-- T5: the two registry evolutions agree if their next updates agree
-- on the actually visited state (equal initial registers assumed).
def run {R : Type} (step : R → R) (r : R) : Nat → R
  | 0 => r
  | n + 1 => step (run step r n)

theorem repeated_trace_indistinguishability {R : Type}
    (f g : R → R) (r : R)
    (h : ∀ n, f (run f r n) = g (run f r n)) :
    ∀ n, run f r n = run g r n := by
  intro n
  induction n with
  | zero => rfl
  | succ n ih =>
    change f (run f r n) = g (run g r n)
    exact (h n).trans (congrArg g ih)

-- T6: retained observations cannot recover a difference on which they agree.
-- Coordinatewise equality entails function equality; no classical choice.
theorem retained_witness_obstruction {D I S Y : Type}
    (w : I → D → S) (q : D → Y) (x y : D)
    (h : ∀ i, w i x = w i y) (hq : q x ≠ q y) :
    ¬ ∃ r : (I → S) → Y, ∀ d, r (fun i => w i d) = q d := by
  have he : (fun i => w i x) = (fun i => w i y) := funext h
  exact collision_forbids_recovery (fun d i => w i d) q x y he hq

-- T7: the same standard applies to an included restrictor.
theorem equal_standard_return {D : Type}
    (J C : D → Prop) (R : D)
    (faithful : ∀ x, C x ↔ ¬ J x)
    (failure : ¬ J R) : C R :=
  (faithful R).mpr failure

#print axioms collision_forbids_recovery
#print axioms restriction_shrinks_viability
#print axioms new_viable
#print axioms changed_viable
#print axioms empty_edges_no_successor
#print axioms repeated_trace_indistinguishability
#print axioms retained_witness_obstruction
#print axioms equal_standard_return

end ThreatSeam

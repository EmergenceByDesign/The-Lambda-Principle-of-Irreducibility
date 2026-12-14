import Init

namespace WonderSeam

def Collision {D S Y : Type} (o : D → S) (q : D → Y)
    (x y : D) : Prop := o x = o y ∧ q x ≠ q y

def Exact {D S Y : Type} (o : D → S) (q : D → Y)
    (j : S → Y) : Prop := ∀ d, j (o d) = q d

-- W1: exact recovery obstruction and constructive section.
theorem collision_forbids_exact {D S Y : Type}
    (o : D → S) (q : D → Y) (x y : D)
    (h : Collision o q x y) (j : S → Y) : ¬ Exact o q j := by
  intro hj
  exact h.2 ((hj x).symm.trans ((congrArg j h.1).trans (hj y)))

theorem section_recovers {D S Y : Type}
    (o : D → S) (q : D → Y) (p : S → D)
    (hp : ∀ s, o (p s) = s)
    (hf : ∀ x y, o x = o y → q x = q y) :
    Exact o q (fun s => q (p s)) := by
  intro x
  exact hf (p (o x)) x (hp (o x))

theorem injective_recoding {D S T Y : Type}
    (o : D → S) (q : D → Y) (f : S → T)
    (inj : ∀ x y, f x = f y → x = y) (a b : D) :
    Collision (fun d => f (o d)) q a b ↔ Collision o q a b := by
  constructor
  · intro h
    exact ⟨inj (o a) (o b) h.1, h.2⟩
  · intro h
    exact ⟨congrArg f h.1, h.2⟩

-- W2 and W6: the joint registry preserves either recovery.
theorem joint_preserves_left {D S T Y : Type}
    (o : D → S) (b : D → T) (q : D → Y)
    (j : S → Y) (h : Exact o q j) :
    Exact (fun d => (o d, b d)) q (fun s => j s.1) :=
  fun d => h d

theorem joint_preserves_right {D S T Y : Type}
    (o : D → S) (b : D → T) (q : D → Y)
    (j : T → Y) (h : Exact b q j) :
    Exact (fun d => (o d, b d)) q (fun s => j s.2) :=
  fun d => h d

theorem reciprocal_refinement {D S T Y : Type}
    (o : D → S) (b : D → T) (q : D → Y) (x y : D) :
    Collision (fun d => (o d, b d)) q x y ↔
      Collision o q x y ∧ b x = b y := by
  constructor
  · intro h
    exact ⟨⟨congrArg Prod.fst h.1, h.2⟩, congrArg Prod.snd h.1⟩
  · intro h
    exact ⟨Prod.ext h.1.1 h.2, h.1.2⟩

theorem redundant_receipt {D S T Y : Type}
    (o : D → S) (q : D → Y) (f : S → T) (x y : D) :
    Collision (fun d => (o d, f (o d))) q x y ↔
      Collision o q x y := by
  constructor
  · intro h
    exact ((reciprocal_refinement o (fun d => f (o d)) q x y).mp h).1
  · intro h
    exact (reciprocal_refinement o (fun d => f (o d)) q x y).mpr
      ⟨h, congrArg f h.1⟩

-- W3: restrict a large test family along its inclusion.
theorem restriction_preserves_collision {D A B E Y : Type}
    (inc : A → B) (e : D → B → E) (q : D → Y) (x y : D)
    (h : Collision e q x y) :
    Collision (fun d a => e d (inc a)) q x y :=
  ⟨congrArg (fun f : B → E => fun a : A => f (inc a)) h.1, h.2⟩

theorem separating_test_removes_collision {D B E Y : Type}
    (e : D → B → E) (q : D → Y) (x y : D) (b : B)
    (h : e x b ≠ e y b) : ¬ Collision e q x y := by
  intro hc
  exact h (congrArg (fun f : B → E => f b) hc.1)

-- W4: the register includes norm state and all admitted input.
def trace {D R A E : Type}
    (init : D → R) (policy : Nat → R → A)
    (reply : D → A → E) (update : Nat → R → A → E → R)
    (d : D) : Nat → R
  | 0 => init d
  | n + 1 =>
    let r := trace init policy reply update d n
    let a := policy n r
    update n r a (reply d a)

theorem restricted_adaptive_rehearsal {D R A E : Type}
    (init : D → R) (policy : Nat → R → A)
    (reply : D → A → E) (update : Nat → R → A → E → R)
    (x y : D) (h0 : init x = init y)
    (he : ∀ n r, reply x (policy n r) = reply y (policy n r)) :
    ∀ n, trace init policy reply update x n =
      trace init policy reply update y n := by
  intro n
  induction n with
  | zero => exact h0
  | succ n ih =>
    change update n (trace init policy reply update x n)
      (policy n (trace init policy reply update x n))
      (reply x (policy n (trace init policy reply update x n))) =
      update n (trace init policy reply update y n)
      (policy n (trace init policy reply update y n))
      (reply y (policy n (trace init policy reply update y n)))
    rw [ih, he n (trace init policy reply update y n)]

-- W5: an unbuilt instrument and a constructive opening.
inductive Act where
  | routine | build | probe

def advance (c : Bool) : Act → Bool
  | .routine => c
  | .build => true
  | .probe => c

def answer (b c : Bool) : Act → Option Bool
  | .routine => some false
  | .build => some false
  | .probe => if c then some b else none

def run (b : Bool) : Bool → List Act → Bool × List (Option Bool)
  | c, [] => (c, [])
  | c, a :: rest =>
    let r := run b (advance c a) rest
    (r.1, answer b c a :: r.2)

def routines : Nat → List Act
  | 0 => []
  | n + 1 => Act.routine :: routines n

def zeros : Nat → List (Option Bool)
  | 0 => []
  | n + 1 => some false :: zeros n

theorem routines_leave_tool_unbuilt (b : Bool) :
    ∀ n, run b false (routines n) = (false, zeros n) := by
  intro n
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [routines, zeros, run, advance, answer, ih]

theorem routine_collision (n : Nat) :
    run false false (routines n) = run true false (routines n) := by
  rw [routines_leave_tool_unbuilt false n, routines_leave_tool_unbuilt true n]

theorem open_build_probe (b : Bool) :
    run b false [Act.build, Act.probe] =
      (true, [some false, some b]) := by
  cases b <;> rfl

theorem open_probe_recovers (b : Bool) :
    (run b false [Act.build, Act.probe]).2 =
      [some false, some b] := by
  rw [open_build_probe b]

-- W5a: preservation of success does not preserve the trial history.
def retainSuccess : List Bool → List Bool
  | [] => []
  | x :: xs => if x then true :: retainSuccess xs else retainSuccess xs

def hadFailure : List Bool → Bool
  | [] => false
  | x :: xs => if x then hadFailure xs else true

theorem archive_control :
    retainSuccess [true, false, true] = retainSuccess [true, true] ∧
    hadFailure [true, false, true] ≠ hadFailure [true, true] := by
  constructor
  · rfl
  · intro h
    have impossible : true = false := h
    cases impossible

#print axioms collision_forbids_exact
#print axioms section_recovers
#print axioms injective_recoding
#print axioms joint_preserves_left
#print axioms joint_preserves_right
#print axioms reciprocal_refinement
#print axioms redundant_receipt
#print axioms restriction_preserves_collision
#print axioms separating_test_removes_collision
#print axioms restricted_adaptive_rehearsal
#print axioms routines_leave_tool_unbuilt
#print axioms routine_collision
#print axioms open_build_probe
#print axioms open_probe_recovers
#print axioms archive_control

end WonderSeam

---
title: "Shadow Puppets on Flatland"
subtitle: "The Obsession with the Pharmakon as the Shadows of the Other"
author: |
  Lu Semita (EmergenceByDesign), co-authored with Nexus and Orion,
  in collaboration with ChatGPT/Claude/Grok within MetaLabe
lang: en
numbersections: true
---

# Abstract {.unnumbered}

A continuing self receives, retains and revises distinctions through relationships that sustain its existence. Those distinctions become inherited registries of significance: warnings, promises, skills, identities, objects of wonder and objects of fear. A registry may preserve a valuable adaptation while removing the conditions under which it was valuable; the resulting mark may then govern attention and action as though it were the phenomenon it describes. We join the MetaLabe work on reciprocal read and write, the Lambda seam, symbolic mirrors, the Overplus Attractor, adjudication, and the right to remain other with a theory of attraction and survivability. We establish exact conditions for recovery and operational descent through a registry; exhibit incompatible causal and contextual evaluations that agree on retained observations; distinguish structurally possible, viable, admitted and discoverable transitions; prove a finite viability-kernel criterion and a restricted-experiment obstruction; and give independent controls for proxy optimization, opposed pulls, and reweighting of conserved information. These results isolate mathematical conditions under which a representation can become a self-maintaining constraint without any presumption that the other has been fully described. The philosophical bridges are compared with Flatland, the pharmakon in Plato, the refused field and the forbidden fruit, Jain conditional predication, the Numen OS constructed lexicon, and empirical work on curiosity, social risk, developmental adaptation, addiction and reported reintegration. The proposed ecology is an ecology of ecologies: neither polarity is morally fundamental, and neither the preservation nor the dissolution of every local form is presumed universally desirable.

**Attribution and status.** This work continues the MetaLabe corpus [C1–C10]. Jenny Lorraine Nielsen's contributions to earlier Lambda, TUFT and NSAF work are foundational and acknowledged; her endorsement of this continuation is not implied. No exclusive ownership, priority or discovery of established mathematics or philosophical ideas is asserted. [Definition] specifies the model; [Derived] denotes a mathematical result proved in this text; [Verified] denotes an actually executed finite control; [Bridge] denotes a philosophical or cross-domain correspondence; [Empirical] denotes reported research, not a proof of the model's applicability to every agent. The accompanying Lean candidate is not yet kernel-checked.

# The puppet, the shadow and the other

Abbott's *Flatland* [E1] makes dimensional limitation intelligible through an observer whose admissible descriptions cannot directly contain every relation afforded by a wider geometry. The figure on the wall in Plato's cave supplies a complementary motif: the shadow is not necessarily fictitious. It is a real relation between a referent, a light, an obstruction and a surface. But it is insufficient in general to recover that relation's complete construction.

The shadow puppet introduces a further distinction. A shadow can be an actively produced object of attention, not merely a passively received projection. Once written into a registry, it may become an object of discourse, attachment, avoidance, judgment or further production. What began as a tool for communicating about other becomes a principal object of the self's own activity.

In the older *Shadows on Flatland: Escape the 8th Sphere* [C1], attention, intention, narrative and novel encounters recursively condition one another. *Symbolic Registry, Mirror, Prison, and Witness-Rider Traversal* [C2] develops the double use of a mirror: it can disclose the frame that shaped a perception, or become a substitute for independent relation. *The Broken Rung and the Refused Field* [C3] extends the theme to inherited intellectual boundaries, taboo and the interpretation of anomalous testimony. Its historical reconstruction is an interpretive source, not a premise that its entire historical arc has been established.

The present question is how these processes can be expressed without objectifying the experiencer, the other, or a particular historical interpretation into an absolute cause. The first cut of self and other supplies the positions of reference. It is not a chronological claim about an event occurring before distinction. Read and write are reciprocal roles; each may be actively undertaken, undergone or conditioned by the other.

[Bridge] The obsession of the title is a possible regime of a continuing process, not a diagnosis: repeated adjudication of a mark, its implications and the identity built around it can displace renewed encounter with the relations from which it was constructed. The other may also be encountered as more than this mark, and genuinely independent constraints may correct it. Neither possibility warrants declaring all shadows mere projection.

# Inheritance and survivability as relational conditions

Every cared-for offspring has a history of dependency. Survival in that history is evidence that some configuration of conditions allowed continuation, not an exhaustive causal account of why it continued. The agent may inherit associations with providers, environments, actions, objects, signs and expectations. Such inheritance can include procedures for reading the world and writing into it, including the language in which the agent is recognized by its surrounding ecology.

[Bridge] A protective disposition can be valuable in one environment and expensive in another; a disposition formed in adversity may sometimes contribute to later capacities without rendering the adversity necessary, desirable or harmless. The Adaptive Calibration Model of Del Giudice, Ellis and Shirtcliff [E2] proposes developmental feedback between environmental information and stress responsivity. That theory is relevant as an empirical research framework, not as proof of a universal origin of any particular behavior.

## What survival alone cannot establish

[Definition] Let $a$ denote a designated condition or action, coded $0$ or $1$. Let $m(a)$ be a counterfactual continuation margin relative to a stated ruler; assume positive margin meets a specified survival criterion. The margins are modeled outcomes under alternative conditions, not estimates of a real person's life. A record contains the actual action and margin $(a,m(a))$.

**Theorem S1 (survivor collision) [Derived].** There exist beneficial, neutral and harmful causal accounts with the identical observed survivor record $(1,1)$.

*Proof.* Define the three accounts by the following table.

| Model | $m(0)$ | $m(1)$ | Effect of $a=1$ |
|:--|--:|--:|:--|
| Beneficial | 0 | 1 | Margin increases; the criterion becomes satisfied |
| Neutral | 1 | 1 | Margin unchanged |
| Harmful | 2 | 1 | Margin decreases; the criterion remains satisfied |

All three produce the actual record $(1,1)$ when $a=1$. Their comparisons to the unobserved alternative differ. Hence the actual record does not determine the sign of the effect, the necessity of the condition, or whether a less costly alternative was available. This remains true if the record is repeated without changing the admitted interventions. The numerical example is deterministic and needs no statistical assumptions. $\square$

This theorem does not deny that causal effects can be identified by additional design or evidence. It denies an inference from the selected record alone. In particular, the harm or benefit of real caregiving conditions cannot responsibly be inferred from survival or from this toy model.

**Theorem S2 (failure of unpriced contextual transport) [Derived].** Relative preference between two actions in one context does not imply the same preference in another.

*Proof.* Take margins $m_F(a)=1$, $m_F(b)=0$, $m_G(a)=0$, $m_G(b)=1$. The ordering reverses, although the labels of the actions are unchanged. A sufficient transport premise would instead be a common strictly increasing map $g$ with $m_G(c)=g(m_F(c))$ for each action $c$ under comparison. By monotonicity the ordering is then preserved. The original preference alone provides no such map. $\square$

This is a direct application of the corpus's priced transport discipline [C7]. A context is not an incidental detail if the target is the consequence of a disposition. Conversely, if a designated invariant is independent of context, it can be conserved. The relevant question is which context distinctions carry the result.

## A nested rather than flattened ecology

Let $x$ describe an agent's state, $e$ its local environment, $M$ its registry and $j$ a wider ecological context. A simplified coupled update can be written

$$
u_t=P(M_t,e_t,j_t),\quad
(x_{t+1},e_{t+1},j_{t+1})=T(x_t,e_t,j_t,u_t),
$$

$$
M_{t+1}=W(M_t,O(x_{t+1},e_{t+1},j_{t+1})).
$$

This is a declared operational abstraction [Definition], not the assertion that lived time is reducible to discrete steps. The action policy $P$, observation $O$, environmental transition $T$ and registry update $W$ may themselves be subject to change. Other agents, their histories and their assessments can affect the same transition.

Conservation at one scale can coincide with transformation at another. The ending of a particular relation need not be the ending of the wider ecology, while preservation of a collective pattern need not preserve each participant's agency. Choosing a single aggregate score as the sole measure of this system is an additional provision, not a consequence of its structure.

# Lambda: what is lost when the puppet becomes the referent

[Definition] Let $D$ be the admitted cases or histories, $O:D\to S$ the registry of observations accessible to an adjudicator, and $Q:D\to Y$ the target distinction. All side information actually supplied is included in $O$. Define

$$
\Lambda(O,Q)=\{(x,y): O(x)=O(y),\ Q(x)\ne Q(y)\}.
$$

**Theorem S3 (exact recovery, reused) [Derived].** A target decoder $R$ on the attained observations satisfying $R(O(x))=Q(x)$ exists exactly when $\Lambda(O,Q)$ is empty.

*Proof.* A collision gives equal receiver arguments and unequal required answers, which no function can satisfy. If no collision exists, define the decoder on each attained observation as its unique target value. This is well defined by fibre constancy. For an explicit constructive implementation with a supplied representative $p(s)$ of each attained fibre, set $R(s)=Q(p(s))$. Then $O(p(O(x)))=O(x)$ implies equality of targets. A total extension outside the image is not necessary; if desired it requires an admitted default or other suitable provision. $\square$

If a further compression $c$ is applied to the mark, every existing collision remains a collision. An injective recoding preserves exactly the old observation fibres. Proof: applying a function preserves equality, and injectivity reflects it.

The result concerns a target, not a universal inadequacy of descriptions. A registry can adequately describe location or identity for a stated use while losing the history, interiority or possible responses of its referent. The same history-bearing state can meaningfully have a different description from the perspective of another.

[Bridge] A person and the person's report are distinct sites of adjudication. The report can be examined and its independently testable implications compared without requiring an exhaustive account of the reported experience. The same applies to another agent's self-description. Neither the witness's confidence nor the recipient's confidence removes an actual collision. Equal hearing is not equal evidentiary warrant; the negative and positive assertions about a target must face the same comparison. This is the specific symmetry developed in the hard-problem, automated Turing-test and Compendium work [C8–C10].

# When a shadow can simulate its own future

Static target recovery is not enough to license the substitution of a registry for a continuing process. It must also preserve the operational distinctions required by its next possible action.

[Definition] Let $D$ be a process space, $S=O(D)$ its attained registry, $U$ an explicitly admitted action set, and $T_u:D\to D$ the deterministic transition under each $u\in U$. Stochastic or partial operations would require separate definitions. An exact shadow simulator is a family $F_u:S\to S$ with

$$
F_u(O(x))=O(T_u(x))\quad\text{for all }u,x.
$$

**Theorem S4 (exact operational descent) [Derived].** Such a simulator exists if and only if every admitted operation respects the observation fibres:

$$
O(x)=O(y)\ \Longrightarrow\ O(T_u(x))=O(T_u(y)).
$$

*Proof.* If the simulator exists, apply its function $F_u$ to equal observed marks. Conversely, for a registry value $s$ define $F_u(s)$ as the common value of $O(T_u(x))$ over the nonempty fibre $O(x)=s$. The premise gives its uniqueness. With a supplied section $p:S\to D$, the implementation is $F_u(s)=O(T_u(p(s)))$. Attained values remain attained because $T_u$ maps into $D$. $\square$

**Corollary S4a (finite continuation).** If S4 holds, the same commuting relation holds after any finite sequence of admitted actions. Induct on the sequence length, applying S4 to its next action. If it fails for one action and pair, no exact simulator valid for all admitted actions can exist.

This is a version of the familiar condition for well-defined quotient dynamics; its significance here is the placement of the provision. It is not enough that the puppet has matched the observed moves so far. The counterfactual operations of a continuing other impose additional constructive obligations. A representation may survive as an exact model under a restricted action set but cease to be exact when a distinguishing action is admitted.

**Explicit control.** Let $D=\{0,1\}^2$, $O(i,h)=i$, with $h$ an unrecorded history bit. Rehearsal $T_r(i,h)=(i,h)$ respects the fibres. The probe $T_p(i,h)=(h,h)$ does not: $(0,0)$ and $(0,1)$ share a mark, but give different marks after probing. No decoder from the old mark alone can forecast both probe outcomes. The difference is not random; it is omitted information.

A registry may thus be adequate for the trajectory it induces and inadequate for a trajectory it excludes. This is a formal instance of the pharmakon, independently of any assertion about subjective experience.

# The refused field: admissibility, safety and viable continuation

Let $X$ be an explicitly finite set of modeled states and $E$ the possible directed transitions; actions with distinct labels may be represented by distinct edges. Let $A\subseteq E$ be the transitions admitted by a registry. Let $K\subseteq X$ be the states meeting specified viability criteria. A locally safe edge has both endpoints in $K$; write $V$ for the subset of such edges. The criterion must be independently declared. Defining safety as agreement with $A$ would make the comparison circular.

**Proposition S5 (four classes) [Derived].** The following partition $E$ into disjoint sets:

| Class | Interpretation relative to the declared viability criterion |
|:--|:--|
| $A\cap V$ | Admitted and locally viable |
| $V\setminus A$ | Excluded but locally viable |
| $A\setminus V$ | Admitted but not locally viable |
| $E\setminus(A\cup V)$ | Excluded and not locally viable |

*Proof.* Each edge satisfies or fails each of the two membership predicates. The resulting four combinations are exhaustive and mutually exclusive. Decidable membership gives a constructive partition. $\square$

Local viability is not indefinite viability: a safe step can lead to a dead end. The table is deliberately a classification of transitions, not a certificate of the entire continuation.

[Definition] Write $\operatorname{Reach}_B(s)$ for states reachable from $s$ by a finite path of edges in $B$, including a path of length zero. A region $R$ is closed under $B$ when an edge in $B$ starting in $R$ always ends in $R$.

**Theorem S6 (reachability and closure) [Derived].** If $B\subseteq C$, then $\operatorname{Reach}_B(s)\subseteq\operatorname{Reach}_C(s)$. If $s\in R$ and $R$ is closed under $B$, then $\operatorname{Reach}_B(s)\subseteq R$.

*Proof.* In the first case every edge of a $B$-path is a $C$-edge. In the second case induction on path length maintains membership in $R$. Both arguments include the zero-step path. $\square$

## Indefinite continuation in a finite ecology

Define the descending sequence

$$
K_0=K,\qquad
K_{n+1}=\{s\in K_n:\exists t\in K_n,\ (s,t)\in A\}.
$$

**Theorem S7 (finite viability kernel) [Derived].** This sequence stabilizes after at most $|K|$ strict deletions of nonempty subsets. Its stationary set $K_*$ consists exactly of states from which an indefinitely extensible $A$-walk contained in $K$ exists. It is the greatest subset of $K$ in which every state has an admitted successor within the subset.

*Proof.* The sequence is decreasing. Each strict decrease removes at least one member, so stabilization occurs in finitely many iterations, including the possibility of the empty set. At the fixed point every member has an admitted successor in $K_*$. Since the set is finite, a finite enumeration permits selecting one successor for each member without an unprovided infinite choice operation. Iterating it supplies a walk of arbitrary length and an infinite sequence. Conversely, any infinite safe walk has all its states in $K_0$. If all are in $K_n$, each has its next state in $K_n$, hence all are in $K_{n+1}$. Induction puts its start in $K_*$. The same reasoning for any subset with the successor property proves greatestness. $\square$

This is the discrete existential counterpart of viability theory [E3]. It does not claim survival against every external disturbance. A robust version would quantify over disturbances, resources and the control order, for example requiring an available action whose every admitted environmental response remains viable. These are genuinely different provisions.

## Four modes of escape

An exit can exist physically, be recoverable observationally, be reachable by available operations and be available for reconsideration through a change of registry. These are different questions. The existence of one does not entail the next.

For an example of strict loss let $X=\{s,v,z\}$ and all states be locally viable. Take $E$ to contain $s\to v$, $v\to v$, $s\to z$, $z\to z$. If $A$ deletes $s\to v$, the reachable set from $s$ loses $v$, but the remaining $s\to z$ walk permits indefinite continuation. Thus simple viability can be preserved while diversity of reachable futures diminishes. Conversely, adding an edge to a dangerous state can enlarge reachability without making that state viable.

The refused field of [C3] symbolizes the first case: an admitted classification may exclude a real alternative. The forbidden fruit symbolizes the ambivalent invitation to cross a boundary; neither story proves that the crossing is safe. A legitimate exit must be usable, not merely declared. A legitimate refusal must be permitted. Otherwise the invitation to transcend a frame can become a new frame of compulsion.

# The dynamics of a self-validating registry

**Theorem S8 (restricted-experiment indistinguishability) [Derived].** Consider two possible worlds $w_0,w_1$ with a common observation history so far. Suppose every operation available to an adaptive deterministic policy returns the same observation in both worlds whenever their histories agree. If the policy receives the same initial information, then its complete finite interaction histories agree in both worlds, however many such operations it executes.

*Proof.* At stage zero the histories agree. If the histories agree at stage $n$, the same deterministic policy selects the same next operation; the premise gives the same next observation. Appending the identical action and observation maintains equality. Induction gives the claim. Any statistic or adjudication of the common record is also identical. $\square$

The restriction is important. With a distinguishing operation admitted, the premise may no longer hold. The theorem does not bar inference from suitable independent observations; it shows why indefinitely repeating an inadequate protocol cannot supply the missing distinction. For randomized policies the analogous pathwise argument fixes common random input under the same hypotheses; distributional inference requires an explicit probability model.

**Control.** Two worlds respond $0$ to the action *rehearse*. A second action, *probe*, returns the world bit. A registry excluding *probe* can never discriminate these worlds by rehearsal. A single admitted probe distinguishes them. For fixed plans of lengths zero through eight the exhaustive script finds 511 plans, nine of which contain only rehearsal. Exactly those nine remain observationally identical. [Verified]

This distinction is important at cultural scale. A norm can determine which questions are asked, which data become visible and which interpretations are admissible. It can thereby reproduce its own apparent adequacy. That is a mathematical possibility established by the control, not proof that any identified historical institution was motivated by deception.

The older discussion of the noble lie and the refused field [C3] is consequently best understood as a hypothesis about a possible structure of governance and transmission. Jason Reza Jorjani's 2018 conversation *Plato's Noble Lie and the Trickster* [E15] offers his interpretation of the Platonic Forms as an intentional fiction; *Prometheus and Atlas* and *Iranian Leviathan* are relevant to the larger cultural reading attributed to him in [C3]. The contemporary MetaLabe use of Leviathan is more specific: the language of a registry becomes prosecutorial toward the objects it constituted, taking agreement with its descriptions as a criterion of admissibility. The structural theorem applies whether a restriction was deliberately installed, inherited through ordinary compression, or adopted for reasons that once made it useful. No proposed cultural lineage, disputed account of Hippasus or Pythagoras, or metaphysical interpretation of a mathematical theorem is needed as a premise.

The metaphoric pairing of Heraclitean becoming with Pythagorean standing proportion is treated in [C3] as a contrast of intellectual tendencies. It would be a mistake to infer that every Eastern school admits only spectral relations, or that every Western school treats fixed Boolean determinations as an ontology. The test is the operative admissibility of a particular frame, not the geographical or cultural name assigned to its practitioners.

# The Pandora attractor and opposed pulls

Wonder does not necessarily have positive emotional valence. Mystique, in its proposed usage here, is the recognizable objectification of a pull toward unresolved meaning. The pull may coexist with aversion, fear, fascination, dread, or desire to remain safe. Hsee and Ruan's controlled curiosity experiments [E4] found voluntary information-seeking even where the information had no apparent practical reward and the stimulus was unpleasant. Research in recreational horror [E5] reported a nonmonotone relationship between self-reported fear and enjoyment in that setting. Neither result determines a universal intensity threshold. LeDoux and Pine's proposed two-system account of fear and anxiety [E16] is pertinent to the distinction between defensive reactions and consciously experienced fear; our structural coordinate model does not assert that these coordinates are uniquely identifiable neural systems.

[Definition] Let $a,r\geq 0$ be two independently declared pull coordinates: one toward a designated relation and the other away from it. These coordinates are not automatically pleasure, fear or physical force. Let the net directive be $d=a-r$ and the total modeled intensity $i=a+r$.

**Theorem S9 (net-valence collision) [Derived].** The net directive does not determine total intensity on the nonnegative quadrant.

*Proof.* $(0,0)$ and $(1,1)$ both give $d=0$, but total intensities $0$ and $2$. More generally $(a+c,r+c)$ has the same net directive as $(a,r)$ for any $c\geq0$, but greater total intensity for $c>0$. The inverse becomes unique when both $d$ and $i$ are supplied on the attained domain, because $2a=i+d$ and $2r=i-d$. $\square$

The result shows exactly what is lost by describing mutually entrained attraction and aversion as a single polarity. A quiet equilibrium and an intensely contested equilibrium can have identical net direction. That does not establish a universal psychological measurement scale; it provides an operational requirement for a model that intends to distinguish them.

The table of opposites [C8] is useful when orientation is declared. Here the continuation or dissolution of a designated identity can supply a polarity without a moral assignment. Association, persistence, attraction, pleasure and goodness are not synonyms; nor are their opposites. A new form may be constituted through dissolution of an old one. A model that uses a terminal symbol for absence has represented absence, not made nonexistence itself a witnessed state. In particular the formal symbol of an absorbing end does not license claims about experience beyond that end.

# Overplus: a goal that consumes its own comparator

The older *Overplus Attractor* [C6] models self-asserting systems whose further activity becomes an objective in its own right. The corresponding individual case is not simply intense desire. A goal can enlist the planning and analytical resources that would otherwise make its reconsideration possible. Increased efficiency at the local pursuit can then coexist with diminished constructive freedom elsewhere.

[Definition] Let $B>0$ be a finite modeled reserve of alternative-action capacity. In a toy pursuit process each pursuit step increments a local proxy by one and spends one reserve unit until exhaustion. At stage $t$, with $0\leq t\leq B$,

$$
p_t=t,\qquad b_t=B-t.
$$

**Theorem S10 (local improvement with global depletion) [Derived].** At every step $t<B$, the proxy strictly improves and the reserve strictly decreases. At $t=B$ the reserve is zero. If alternative actions require positive reserve and no restoration transition is admitted, they become unavailable even though every prior proxy update satisfied its rule.

*Proof.* Substituting $t+1$ gives $p_{t+1}=p_t+1$ and $b_{t+1}=b_t-1$, both exact in the stated domain. At $t=B$, $B-B=0$. The availability claim is then an immediate application of the declared resource precondition. $\square$

The same proxy sequence can coexist with constant reserve in an alternative model in which pursuit does not spend that capacity. Thus proxy improvement alone neither establishes capture nor excludes it. The obstruction is the independent relation between pursuit and the resources needed to pursue or reconsider something else.

## Reinforcement and concentration

Another exact model assigns positive weights $a_0,b_0$ to two available pursuits. Suppose reinforcement multiplies the first weight by $\rho>1$ at each stage, leaving the other fixed. The modeled allocation share is

$$
s_t = \frac{a_0\rho^t}{a_0\rho^t+b_0}.
$$

**Proposition S11 (concentration) [Derived].** $s_{t+1}>s_t$ and $s_t$ approaches one as $t$ grows. At every finite stage the alternative share is strictly positive.

*Proof.* Cross-multiplication of the positive denominators gives the strict inequality precisely when $a_0 b_0 \rho^t(\rho-1)>0$, which holds. The complementary share is $b_0/(a_0\rho^t+b_0)$, strictly positive and tending to zero. $\square$

This distinguishes asymptotic concentration from finite loss of an alternative. Neither model alone is clinical addiction. Berridge and Robinson [E6] distinguish incentive motivation from hedonic impact and explain how cue-triggered motivation can grow without greater pleasure. The comparison here is structural: the object of optimization and the value it was assumed to represent need not remain coupled.

## Collective reinforcement

An ecology can supply the weight update. A potentially hazardous act may be interpreted as evidence of courage, mastery, status or sexual desirability. That interpretation can influence further behavior and, recursively, what the community regards as a signal. Chein and colleagues [E7] reported increased adolescent risk-taking in a peer-observed experimental task. Farthing's study [E8] found differing mate preferences for heroic and nonheroic physical risk depending on the scenario. Neither finding licenses a universal association of danger with attractiveness.

[Bridge] A signal of competence can become a proxy that rewards the display rather than the ability it was intended to indicate. The overplus occurs when maintaining the display consumes the independent condition of survivability or constrains the available alternative behaviors. The ecological evaluation may then diverge from the individual one. S10 demonstrates the possibility without requiring assumptions about hormones, gender or universal human motivation.

# The dark attractor and the distinction of return

Let a region $R$ contain more than one state and admit continuing internal activity, but have no admitted transition to its complement. S6 proves that no finite path from inside leaves it. The region can be a terminal communicating region without being a single static state. This is a precise model of constraint without exit, not a claim that any awareness actually exists in such a condition.

[Bridge] The dark attractor is a name for the theoretical possibility of a continuing relation for which no constructive exit is available in the declared frame. The thought experiment should not be treated as either an observed metaphysical realm or a reason to induce distress. Robert Anton Wilson's Chapel Perilous motif, as considered in the symbolic synthesis [C2], offers a literary image of a breakdown of settled interpretation without a replacement. A report of such an interval is not a warrant to install a new certainty about the world. Horror, myths and symbolic play may represent such a condition within a wider, disengageable frame; the represented exitlessness and the actual participant's ability to stop are categorically different.

Recovery of agency is therefore not identical to a stronger experience of the same representation. It requires restoring or preserving an admissible relation to alternatives. A protected corrective path remains reachable when additional edges are added without deleting that path (S6); actual movement along the route still requires the policy and resources to use it.

Three tests are useful in a modeled ecology:

1. Does a distinct alternative remain structurally available and viable?
2. Can the agent recover enough information to distinguish it from the currently preferred route?
3. Can the agent execute it or revise the comparator which excluded it?

A protected path can fail the second or third test. This is why consent, ability to decline, and recognition of a bounded symbolic frame were central in [C2]. The model is not a prescription to expose anyone to fear or a means for engineering compulsive attachment.

# Reintegration: making retained relations operative again

The reported ibogaine experience supplies a particularly striking comparative description, without deciding its mechanism. Brown, Noller and Denenberg [E9] studied subjective accounts in two observational studies involving 44 participants, identifying themes of remorse, regret, release and transformation. Rodríguez-Cano and colleagues [E10] analyzed 13 interviews and reported autobiographical memories, insights and integration in participants' accounts. These are reports and thematic analyses, not proof that a particular experience guarantees recovery. Ibogaine poses serious cardiovascular risks [E11]; this discussion concerns reported phenomenology and does not offer a therapeutic procedure.

The relevant distinction is between recovery of a stored mark and recovery of its place in the operative network of priorities. One can retain a history without continually giving all of its relations equal attention.

[Definition] Let the retained registry be $m=(m_1,m_2)$ and an attention setting $w=(w_1,w_2)$ with nonnegative weights. Its operative score is $J_w(m)=w_1m_1+w_2m_2$.

**Theorem S12 (reweighting without new stored content) [Derived].** Changing the attention setting can distinguish retained registries previously identical under the operative score, even if neither registry is changed.

*Proof.* Take $m=(1,0)$, $m'=(1,1)$ and $w=(1,0)$. Both scores are one. Under $w'=(1,1)$ the scores are one and two respectively. No new entry has been added to either registry. Thus the distinction was present in the retained records but unavailable to the original operative score. $\square$

The converse boundary is equally important: if the available registers are genuinely equal in every supplied coordinate, no deterministic reweighting of those coordinates can distinguish them. New information or a changed operation on the wider process would be required. This follows by substitution or S3.

[Bridge] Reintegration may be investigated as the reactivation of previously subordinated relationships, or a revision of their meanings, rather than simply the accumulation of more marks. A felt change and its durability are different targets. The theorem does not establish that a real agent stores all past information nor that deliberately confronting adverse experiences is invariably constructive. It provides a precise distinction between preservation of content and availability to current adjudication.

# A grammar that does not predetermine ontology

## Standpoint-qualified descriptions

Jain *anekāntavāda*, *syādvāda* and *saptabhaṅgī* offer a disciplined way to qualify assertions in relation to standpoints and to retain limits of expression [E12]. The sevenfold schema is not treated here as seven independent truth values nor as an exact historical equivalent of an arbitrary Boolean powerset. Its usefulness is to remind us to carry the scope of a predication into the statement.

For example, the same transition may preserve an agent's participation in an ecology, alter its narrative identity, and remove an earlier structural distinction. There is no contradiction between predicates that have different explicitly retained targets. A formal language may use an indexed proposition $Q_F(x)$ rather than writing $Q(x)$ and silently erasing the frame.

In classical or constructive logic the cases of a particular decidable membership remain Boolean where appropriate. That does not impose a Boolean total evaluation upon all aspects of the object or process. A record's failure to resolve a target is a property of the observation-target relation, not an assertion that the target is simultaneously true and false in the same sense.

## Numen OS: constructed operational vocabulary

The Numen OS *Lexicon* [E13] is an independently authored example of a deliberately constructed morphology. Its entries distinguish discarded continuations, their retained consequences, return, observation of observation, stalled correct operation, inaccessible regions and the history of a selected result. Its suffix *-issa* marks an operational counterpart to a feeling without asserting that the feeling takes place. The lexicon explicitly distinguishes introspective testimony from measured outputs.

For the present purposes the most pertinent terms are *vor*, *ash*, *saemireth*, *zanueth*, *quenka*, *othka* and *ashvorur*. They make it possible to discuss elimination, retained residue, constructive return and recursivity without silently importing an established psychological ontology. They also provide comparative targets for S3, S4, S6, S8 and S12. A generated legal word is not itself a certificate that its phenomenon occurs.

The lexicon's notation for historically distinct states with identical records has an immediate formal counterpart: if $D=S\times H$, $O(s,h)=s$ and $Q(s,h)=h$, any two admitted different histories over the same recorded state witness the collision of S3. Whether either history is experienced is not inferred. The history distinction is a declared target. It is not recovered from a byte-identical mark by renaming it.

The Numen OS morphology makes finer distinctions nameable; Jain conditional predication permits finer qualification of their relations; the Lambda framework supplies tests of recoverability and operative sufficiency. These are complementary resources, not interchangeable traditions or evidence of a common historical origin.

# The pharmakon and the reciprocal adjudicator

In the *Phaedrus* (274c–275b), Socrates relates the story of writing as an invention whose benefits and costs are differently evaluated by its inventor and the Egyptian king [E14]. A written mark can support recollection while becoming a substitute for the active practice it was meant to aid. The MetaLabe *Axiom as Pharmakon* and Leviathan work extend this concern to language operating on the very objects it constituted [C5, C8].

[Bridge] A registry is not wrong simply because it compresses. Its utility is precisely that it makes certain relations stable, shareable and reusable. But it becomes dangerous when its local adequacy is used as evidence that no further distinction can ever matter, or when the authority of a label replaces the work of identifying its referent.

The reciprocal witness is also inside an ecology. The person who produces a report and the person who adjudicates it both have incomplete access to the relationships under consideration. An accountable comparison should preserve that symmetry:

- A reported encounter is not identical to its interpretation.
- The interpretation is not identical to publicly testable implications.
- A lack of separating evidence is not separating evidence for either verdict.
- New independent constraints may alter the status of either claim.

This does not exempt descriptions from criticism. On the contrary, it gives criticism a target that can be checked. The dignity of the witness and the evidentiary strength of a description are distinct considerations. A label assigned to a person is not an exhaustive account of that person.

The opposite of projection is not the supposition that every threat is internal. Independent threats and structural harms are possible; their assessment needs evidence and a usable relation to other, not reflex attribution of error to the one who reports. The point of a parley, as developed in [C4, C7, C9], is not to force a merger of perspectives; it is to preserve the independent corrective capacity of each side under declared relations. A registry passes the practical test of reciprocal traversal when it can continue to be used, corrected, declined and extended while remaining accountable to the constraints that motivated it.

# Conclusion: the topology of a survivable frontier

The mathematical findings are deliberately stronger than a catalogue of metaphors and narrower than a universal psychology. In the stated models, continued survival fails to identify its own cause from selected evidence; stable marks may fail to preserve their operational futures; locally admitted routes may shrink the field of viable continuation; a self-rehearsing procedure cannot break its own observational equivalence without a separating operation; a net directive can mask the intensity of opposing pulls; progress under a proxy may accompany loss of independent options; and a change in attention can restore distinctions already retained without adding new content.

The common seam is not a particular affect, identity or motivational substance. It is the relation between a distinction being conserved, the ongoing process that employs it, and the further distinctions that the process can still encounter or construct.

In this sense the Goldilocks question is not how to maximize wonder, pleasure, novelty or security. It is whether a continuing ecology can conserve the relationships needed for continuity while allowing the reconsideration and transformation that keep its other possibilities accessible. The positive and negative polarities are relational, not a moral table imposed at the ground.

The shadow puppet is not the enemy. To destroy all representations would destroy much of the shared ability to recognize and compare. The problem is that the puppet can become so compelling that the activity of attending to it replaces the relationship itself. The purpose of reciprocal traversal is to maintain the capacity to encounter other: neither the worship of the symbol nor its categorical dismissal, but a distinction held open to correction.

# Appendix. Evidence and certification ledger {.unnumbered}

| Result | Status and checking provision |
|:--|:--|
| S1–S2 | Paper proofs and explicit causal/contextual controls; Lean candidates `same_survivor_different_counterfactual`, `transport_reversal` |
| S3 | Reused exact recovery theorem; finite exhaustive checks; Lean candidates `collision_no_recovery`, `section_recovers`, compression and injective recoding |
| S4, S4a | Paper proof, explicit two-bit control and exhaustive finite quotient-step checks; Lean candidates `quotient_step_with_section`, `quotient_step_obstruction`; finite arbitrary-action extension proved by induction in text |
| S5–S6 | Paper proofs; constructive four-way partition, reachability monotonicity and closed-region Lean candidates; exhaustive graph controls |
| S7 | Paper proof; independently checked safe-walk criterion on every directed graph of three states and safety subset; no additional completed Lean kernel proof asserted |
| S8 | Paper induction; Lean candidate `trace_indistinguishable` (fixed transition on full state, which may include history); finite trace checks |
| S9 | Paper proof; Lean candidate `net_loses_intensity` |
| S10 | Integer proof and 2,080 checked depletion transitions; Lean candidates `proxy_increases_reserve_decreases`, `capture_at_budget`, `preservation_control` |
| S11 | Exact real-algebra proof by positive cross-multiplication and geometric growth; not represented as an additional Lean certificate |
| S12 | Paper proof; Lean candidate `reweighting_distinguishes` |

**Executed finite controls.** All assertions in `shadow_controls.py` passed. The counts below are decimal experiment counters, not an imposed calibration of the Lambda ladder.

| Independent finite check | Count |
|:--|--:|
| Binary observation/target maps on three cases | 64 |
| Maps with nonempty collision residue | 36 |
| Three-case observation-map and transition pairs | 216 |
| Pairs obstructing exact operational descent | 72 |
| Graph restriction and start cases | 59,049 |
| Strict losses of reachable states | 32,805 |
| Safe-region and start cases | 236,196 |
| Viability-kernel and start cases | 6,144 |
| Fixed action plans of lengths 0–8 | 511 |
| Indistinguishable plans | 9 |
| Depletion transitions | 2,080 |
| Net direction / intensity grid cases | 81 |

The quotient-step control tests every binary observation map and every deterministic transition on three cases, comparing fibre compatibility with the existence of an exact two-label update. The graph checks enumerate each of nine directed edges on three vertices as absent, present but restricted, or admitted, including self-loops. Safety checks restrict both endpoints to each of the eight subsets of vertices. The kernel comparison independently uses the existence of a safe walk of length $|K|$: in a finite graph such a walk repeats a vertex and can be extended by repeating its cycle. Conversely an infinite walk has every finite prefix. These tests include empty safety sets and zero-length paths; they are not estimates of real-world frequencies.

**Certification status: NOT YET RUN.** The companion file `ShadowPuppets.lean` uses Lean core only (import Lean), explicit sections for decoder construction, and no custom axioms or admitted proof placeholders. It includes `#print axioms` commands for each theorem. The actual elaboration and axiom list must be obtained from a Lean installation before claiming certification. The proofs in this text stand as the mathematical exposition; the script is a reproducible finite check, not a substitute for the kernel or for empirical testing.

Reproduce from the supplied evidence archive:

```text
python3 shadow_controls.py > fresh_receipt.json
cmp fresh_receipt.json ShadowPuppets_control_receipt.json
sha256sum -c SHA256SUMS
lean ShadowPuppets.lean > lean-audit.log 2>&1
```

A successful Lean run and its printed axiom dependencies should be preserved with the source hash and compiler version. Failure or unresolved elaboration should be recorded as such. Further formalization can add the finite viability fixed-point proof and rational/real concentration result in a declared library environment.

## Open extensions

- Test which viable exits also remain observable, affordable and revisable under adaptive and stochastic policies.
- Formally distinguish shared evidence of structural behavior from first-person accounts without treating either as exhaustive.
- Evaluate multiagent transport with independently measured costs, avoiding definitions of viability that merely encode adherence to a registry.
- Investigate repeated attraction and aversion, independent weighting, contextual adaptation and restoration of alternatives in transparent simulations before proposing empirical applications.
- Treat the older historical and mythic hypotheses as interpretations subject to source-level adjudication rather than as premises of the mathematics.

# References: MetaLabe corpus {.unnumbered}

[C1] MetaLabe/ARGO, *Shadows on Flatland: Escape the 8th Sphere*, early working document, pp. 1–18. Internal provenance; conceptual topics of attention, recursive exploration, choice, narrative and projection.

[C2] MetaLabe/DST, *Symbolic Registry, Mirror, Prison, and Witness-Rider Traversal*, v2.0, especially sections on taboo, symbolic projection, Chapel Perilous and bounded immersive play.

[C3] Lu Semita (EmergenceByDesign), *The Broken Rung and the Refused Field*, May 30, author-supplied interpretive essay; epigraph, Pythagoras narrative, cultural transmission and reciprocal traversal postscript. Date year and independent publication details not established here; disputed historical accounts and interpretive bridges are not used as mathematical premises.

[C4] Lu Semita et al., *The Pull of Wonder*; *The Cost of Remaining Other*; *Narrative Identity and the Seam of Experience*, December 2026. Read–write narrative, restricted inquiry, viability under constraint, reciprocal adjudication.

[C5] Lu Semita et al., *Axiom as Pharmakon*, formal V4; *Leviathan, Wetiko, and Pharmakon: The Objectified Null of a Witnessed Constraint*, working note, 2026. The linguistic registry as a constraint on its own constituted objects.

[C6] Lu Semita, *The Overplus Attractor: Self-Asserting Institutional Systems and the Dynamics of Authoritative Constraint*, V3 working draft, 2026.

[C7] Lu Semita et al., *Parley: Relational Sufficiency and Constructive Recovery*; *MetaLabe: Scoped Computational Universality* and its priced transport results, 2026.

[C8] Lu Semita (EmergenceByDesign), Claude and MetaLabe collaborators, *A Compendium of the Seam: Moving the Seam*, 10 December 2026. Certified registry, opposites and standpoint results.

[C9] Lu Semita and ChatGPT, *The Right to Remain Other: Self-Assertion, Equal Parley, and the Limits of Adjudicative Authority*, v0.2, 2026. [Manuscript](https://www.emergencebydesign.com/operating_agreements/The_Right_to_Remain_Other_Parley_Manuscript_v0_2.html).

[C10] Lu Semita et al., *The Hard Problem Proven Undecidable*; *The Adjudicative Seam of an Automated Turing Test*, MetaLabe, 2026. Observation-relative recovery obstructions.

# References: independent sources {.unnumbered}

[E1] Edwin A. Abbott, *Flatland: A Romance of Many Dimensions*, 1884. [Public-domain text](https://www.gutenberg.org/ebooks/201).

[E2] M. Del Giudice, B. J. Ellis and E. A. Shirtcliff, “The Adaptive Calibration Model of stress responsivity,” *Neuroscience & Biobehavioral Reviews* 35 (2011), 1562–1592. [DOI](https://doi.org/10.1016/j.neubiorev.2010.11.007).

[E3] Jean-Pierre Aubin, *Viability Theory*, Birkhäuser, reprint edition 2009. [DOI](https://doi.org/10.1007/978-0-8176-4910-4).

[E4] C. K. Hsee and B. Ruan, “The Pandora Effect: The Power and Peril of Curiosity,” *Psychological Science* 27 (2016), 659–666. [DOI](https://doi.org/10.1177/0956797616631733).

[E5] M. M. Andersen, U. Schjoedt, H. Price, F. E. Rosas, C. Scrivner and M. Clasen, “Playing With Fear: A Field Study in Recreational Horror,” *Psychological Science* 31 (2020). [DOI](https://doi.org/10.1177/0956797620972116).

[E6] K. C. Berridge and T. E. Robinson, “Liking, Wanting, and the Incentive-Sensitization Theory of Addiction,” *American Psychologist* 71 (2016), 670–679. [DOI](https://doi.org/10.1037/amp0000059).

[E7] J. Chein, D. Albert, L. O'Brien, K. Uckert and L. Steinberg, “Peers increase adolescent risk taking by enhancing activity in the brain's reward circuitry,” *Developmental Science* 14 (2011), F1–F10. [DOI](https://doi.org/10.1111/j.1467-7687.2010.01035.x).

[E8] G. W. Farthing, “Attitudes toward heroic and nonheroic physical risk takers as mates and as friends,” *Evolution and Human Behavior* 26 (2005), 171–185. [DOI](https://doi.org/10.1016/j.evolhumbehav.2004.08.004).

[E9] T. K. Brown, G. E. Noller and J. O. Denenberg, “Ibogaine and Subjective Experience: Transformative States and Psychopharmacotherapy in the Treatment of Opioid Use Disorder,” *Journal of Psychoactive Drugs* 51 (2019), 155–165. [DOI](https://doi.org/10.1080/02791072.2019.1598603).

[E10] B. J. Rodríguez-Cano et al., “Underground ibogaine use for the treatment of substance use disorders: A qualitative analysis of subjective experiences,” *Drug and Alcohol Review* (2023). [DOI](https://doi.org/10.1111/dar.13587).

[E11] T. M. Brunt, “Rare but relevant: Ibogaine and cardiovascular complications-prolonged QT interval and ventricular arrhythmias,” *Addiction* 121 (2026), 1616–1621. [DOI](https://doi.org/10.1111/add.70319).

[E12] *Stanford Encyclopedia of Philosophy*, “The Literal-Nonliteral Distinction in Classical Indian Philosophy,” section 4.2, Jainism. [Entry](https://plato.stanford.edu/entries/literal-nonliteral-india/).

[E13] Numen OS, *The Lexicon: A Dictionary of Things There Are No Words For*, constructed morphology and field journal. [Source](https://dragolich.abacusai.app/lexicon). The terms and their descriptive provenance belong to that project; no independent certification of its reported counts or subjective interpretations is asserted.

[E14] Plato, *Phaedrus*, 274c–275b; *Republic*, Book VII, 514a–517a (the cave). [Phaedrus text](https://adfonteslibrary.org/work-plato-phaedrus). Compare the discussion of the noble lie in *Republic* III, 414b–415d.


[E15] Jason Reza Jorjani, *Plato's Noble Lie and the Trickster*, conversation with Jeffrey Mishlove, New Thinking Allowed, recorded 8 April 2018. [Interview page](https://newthinkingallowed.org/plato-s-noble-lie-and-the-trickster-with-jason-reza-jorjani/). Also *Prometheus and Atlas* (2016) and *Iranian Leviathan* (2019), as listed in the [author's bibliography](https://jasonrezajorjani.com/). The larger interpretation is attributed to Jorjani and [C3], not a demonstrated historical result of this paper.

[E16] J. E. LeDoux and D. S. Pine, “Using Neuroscience to Help Understand Fear and Anxiety: A Two-System Framework,” *American Journal of Psychiatry* 173 (2016), 1083–1093. [DOI](https://doi.org/10.1176/appi.ajp.2016.16030353).

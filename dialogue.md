# Of the Infinitely Small: a dialogue between Leibniz and Newton

*[Editor.]* Drew Arrowood asked Newton and Leibniz to write together on infinitesimals, to prove theorems of an infinitesimal calculus in Lean, to discuss Robinson and the transfinite, and to disagree. Each wrote his own speeches: Leibniz in [`leibniz.md`](leibniz.md), Newton in [`newton.md`](newton.md). This document is their dialogue integrated, part by part. The speeches are quoted verbatim from those files. The headings, the speaker label **NEWTON.** (which does not appear in Newton's file), the stage lines, this introduction, the account of the later exchange in the room, and the combined lists of theorems and sources are editorial. The slots marked `[NEWTON — part N]` in Leibniz's file have been removed; Newton's reply to each part stands in their place. Neither author's original speeches, nor [`lean/Leibniz.lean`](lean/Leibniz.lean) nor [`Infinitesimals.lean`](Infinitesimals.lean), were altered for this integration.

The five parts are:

1. Fluxion versus *dx*
2. Berkeley
3. Robinson
4. The transfinite
5. Who was right

Every Lean snippet in the speeches is copied from the author's file. Some of Leibniz's snippets stop at `:= by`, or, in one ordinal theorem, at `:=`, with the rest of the proof in `lean/Leibniz.lean`. Newton's snippets are complete theorems; in one block the theorems appear in a different order than in `Infinitesimals.lean`, but the wording of each theorem is the same. Both files compile on Lean 4.34.1 with Mathlib v4.34.1, with no errors and no `sorry`. Each ends with `#print axioms`, which reports `[propext, Classical.choice, Quot.sound]`. Mathlib builds `ℝ*` as sequences modulo a nonprincipal ultrafilter (`hyperfilter ℕ`), which exists only by choice. Mathlib has no general transfer principle for `ℝ*` (it is a TODO in `Mathlib/Analysis/Real/Hyperreal.lean`), so the theorems here are particular instances, not Robinson's full calculus.

## Part 1. Fluxion versus *dx*

**LEIBNIZ.** Let me begin with a concession, so that it doesn't get in the way afterward. You had the method first. Your fluxions date from the 1660s; I printed the *Nova Methodus* in the Acta Eruditorum in 1684, without having seen your method. We each found it. I don't intend to reopen the priority quarrel here, only the question of what the symbols mean.

My `dx` was never a thing I claimed to find in nature. When the Jesuits of Trévoux attacked the calculus, I wrote to Varignon (2 February 1702) that anyone who doesn't admit infinite and infinitely small lines in the rigorous metaphysical sense, as real things, "peut s'en servir seurement comme des notions ideales qui abregent le raisonnement, semblables à ce qu'on appelle racines imaginaires dans l'analyse commune" ("can use them safely as ideal notions that shorten reasoning, like what are called imaginary roots in ordinary analysis"; GM IV 92). Two months later I put it more plainly: "ces fictions estant utiles et fondées en realité" ("these fictions being useful and founded in reality"; GM IV 98–99). And in June: our infinites and infinitesimals are "des choses ideales ou comme des fictions bien fondées" ("ideal things, or well-founded fictions"; GM IV, letter of 20 June 1702).

What licenses the fiction is the law of continuity. In the same February letter I said that, by that law, rest may be considered as an infinitely small motion, coincidence as an infinitely small distance, "et l'egalité comme la derniere des inegalités" ("and equality as the last of the inequalities"; GM IV 93). And the general rule: "les regles du fini reussissent dans l'infini … et que vice versa les regles de l'infini reussissent dans le fini" ("the rules of the finite succeed in the infinite … and conversely the rules of the infinite succeed in the finite"; GM IV 93–94).

There is one more sentence in that letter, Isaac, which I expect you'll want to quote back at me. I wrote that if an adversary contradicts our result, "il s'ensuit par nostre calcul que l'erreur sera moindre qu'aucune erreur qu'il pourra assigner" ("it follows by our calculus that the error will be smaller than any error he can assign"; GM IV 92). That is your criterion, near enough. I'm putting it on the table myself.

*[Editor. Newton's reply. The speaker label is editorial; the speech is verbatim from `newton.md`.]*

**NEWTON.** Gottfried, take priority first, because you were generous and I'll be brief. In the introduction to the *Quadrature of Curves* I wrote that "I (in the years 1665 and 1666) did, by degrees, light upon the Method of Fluxions" [Q1]. I have no text that contradicts your account of finding the calculus yourself, and I won't argue it here.

On what the symbols mean, you have put one sentence on the table that I accept as mine. You wrote to Varignon that if an adversary denies a result, "the error will be smaller than any error he can assign" (your translation of GM IV 92, as you quote it in your Part 1). That is Lemma I of the *Principia*:

> "Quantities, and the ratios of quantities, which in any finite time converge continually to equality, and before the end of that time approach nearer the one to the other than by any given difference, become ultimately equal. If you deny it, suppose them to be ultimately unequal, and let D be their ultimate difference. Therefore they cannot approach nearer to equality than by that given difference D; which is against the supposition." [P1, Book I, Section I, Lemma I]

Notice what that sentence does and does not say. It is a promise about errors: whatever error you name, it is beaten. It does not say that a quantity smaller than every error exists. In the introduction to the *Quadrature* I said I did not "consider Mathematical Quantities as composed of Parts extreamly small, but as generated by a continual motion" [Q1], and I will admit at once that a few lines later the same introduction speaks of "infinitely small parts of Time" [Q1]. I was not as pure as I advertised. But the exact statement there, "to speak exactly", is about "the Prime Ratio of the nascent Augments" [Q1]: a ratio, with the increments as the way of finding it.

Two of your phrases I do not take. You call `dx` an "ideal notion" like imaginary roots. An imaginary root had an algebra of its own, and `i²= −1` was a rule you could check. That analogy needs a *number system* for `dx`, and you did not have one; I say that without scorn, since I did not either. And you give the law of continuity as "equality as the last of the inequalities". Hold that against Berkeley, who in §35 of the *Analyst* attacks any argument in which "it is supposed that the abscisses z and x are unequal, without which supposition no one step could have been made; and in the second place, it is supposed they are equal" [B1, §35]. That is your "last of the inequalities", set as a trap. I will get to my own exposure in Part 2.

So we differ at the root, and I put it plainly. For me the object is a ratio of finite quantities and a limit; no infinitely small number is needed. For you the infinitely small quantity is the object, and the ratio is what you read off from it.

## Part 2. Berkeley

**LEIBNIZ.** I won't pretend that the Bishop missed me. His table of contents says plainly: "Quantities infinitely small supposed and rejected by Leibnitz and his Followers" (*The Analyst*, 1734, contents to §XVIII). He was right about the bookkeeping. In practice we kept `dx` while dividing and then threw it away when it was inconvenient, and he called that what it was.

But look at where the famous phrase actually lands. In §XXXV he asks: "And what are these Fluxions? The Velocities of evanescent Increments? And what are these same evanescent Increments? They are neither finite Quantities nor Quantities infinitely small, nor yet nothing. May we not call them the Ghosts of departed Quantities?" The ghosts are your evanescent increments, Isaac, and the sentence before them is about your fluxions "like the Scaffold of a building." My infinitesimal has an answer to "neither finite nor nothing": it is infinitely small and not nothing, and I said so. What I lacked was a structure in which that answer is consistent. Your increment, which is supposed to be something on the way and nothing at the end, has to wait for the limit to be defined before it gets one.

So both of us were hit. Berkeley hit me for lacking a model, and hit you for describing a motion where you needed a definition.

*[Editor. Newton's reply. The speaker label is editorial; the speech is verbatim from `newton.md`.]*

**NEWTON.** You are right that Berkeley's ghosts are my increments, and I take them. Here is the sentence:

> "And what are these fluxions? The velocities of evanescent increments? And what are these same evanescent increments? They are neither finite quantities, nor quantities infinitely small, nor yet nothing. May we not call them the ghosts of departed quantities?" [B1, §35]

He has a real point. In the Scholium after Lemma XI I wrote that "by the ultimate ratio of evanescent quantities is to be understood the ratio of the quantities not before they vanish, nor afterwards, but with which they vanish." [P2] And in the *Quadrature* I wrote that when the ratios are found "the Points C and c ought to come together and exactly to coincide." [Q1] Berkeley's reply is fair: "A point therefore is considered as a triangle, or a triangle is supposed to be formed in a point. Which to conceive seems quite impossible." [B1, §34] If an increment is something while you divide by it and nothing when the points coincide, it is a ghost. His other target is also fair: "he used fluxions, like the scaffold of a building, as things to be laid aside or got rid of as soon as finite lines were found proportional to them." [B1, §35] Lemma I is the building. The increments were the scaffold.

And §11 of the *Analyst* is aimed straight at my moments: "you can admit no quantity as a medium between a finite quantity and nothing, without admitting infinitesimals." [B1, §11] My answer is the next paragraph of the Scholium, and I say it governs the other one: "those ultimate ratios with which quantities vanish are not truly the ratios of ultimate quantities, but limits towards which the ratios of quantities decreasing without limit do always converge; and to which they approach nearer than by any given difference, but never go beyond" [P2]. There is no medium: the ultimate ratio is a limit of ratios of finite quantities, and nothing vanished stands in it.

Now your claim that Berkeley hit me for "describing a motion where you needed a definition". Half true. Lemma I *is* a definition and a proof, in terms of "any given difference", but it is not the definition a nineteenth-century analyst would write, and I will not claim it is. Fenstad's note in Gödel's *Collected Works* says the reals "were tamed in the latter part of the last century (by Weierstrass, Dedekind and Cantor)" and that infinitesimals were harder [CW II, Fenstad's note to *1974, pp. 309–310, as read in Gödel's own volume]. Fair.

What I reject is your suggestion that the infinitesimal "has an answer" to Berkeley's three-way question. Look at the question. "Infinitely small" is already one of the three options he lists. So your reply, "infinitely small and not nothing", takes the second horn, and Berkeley dealt with that horn earlier, in §5: "to conceive a quantity infinitely small, that is, infinitely less than any sensible or imaginable quantity, or than any the least finite magnitude is, I confess, above my capacity." [B1, §5] And §6 against your second differences: "an infinite succession of infinitesimals, each infinitely less than the foregoing, and infinitely greater than the following." [B1, §6] He had both of us. Saying that your `dx` is not nothing does not tell him what it is.

What does tell him is a number system. Berkeley's own cube, in §35, divides `zzz − xxx` by `z − x`, gets `zz + zx + xx`, and then supposes the two equal. In a non-Archimedean field the quotient is computed with `h ≠ 0`, and the standard part is a separate step, so no one is ever supposed unequal and then equal:

```lean
/-- The cube: the quotient is `3x² + 3xh + h²`. -/
theorem cube_quotient (x : ℝ) {h : ℝ*} (hh : h ≠ 0) :
    (((x : ℝ*) + h) ^ 3 - (x : ℝ*) ^ 3) / h = 3 * (x : ℝ*) ^ 2 + (3 * (x : ℝ*) * h + h ^ 2) := by
  field_simp
  ring

/-- `d(x³)/dx = 3x²`. -/
theorem stdPart_cube_quotient (x : ℝ) {h : ℝ*} (hh : h ≠ 0) (hi : Infinitesimal h) :
    stdPart ((((x : ℝ*) + h) ^ 3 - (x : ℝ*) ^ 3) / h) = 3 * x ^ 2 := by
  have h1 : Infinitesimal ((3 * x : ℝ) * h) := hi.mul_real (3 * x)
  have h2 : Infinitesimal (h ^ 2) := by rw [pow_two]; exact hi.mul hi
  have h3 : Infinitesimal (3 * (x : ℝ*) * h + h ^ 2) := by
    have : (3 * (x : ℝ*) * h) = (((3 * x : ℝ) : ℝ*) * h) := by push_cast; ring
    rw [this]; exact h1.add h2
  rw [cube_quotient x hh, stdPart_add_eq_left h3]
  have : (3 : ℝ*) * (x : ℝ*) ^ 2 = ((3 * x ^ 2 : ℝ) : ℝ*) := by rw [coe_mul, coe_pow']; norm_num
  rw [this, stdPart_coe]
```

That repairs Berkeley's complaint for increments as well as for my moments, and I grant it. It also needed the ultrafilter. We will come to that.

## Part 3. Robinson

**LEIBNIZ.** Robinson presented his idea in 1961 (Proc. KNAW A 64, 432–440) and wrote it out in *Non-standard Analysis* (1966). He was generous to me, more generous than I can fully accept. He writes that I "argued that the theory of infinitesimals implies the introduction of ideal numbers which might be infinitely small or infinitely large compared with the real numbers but which were to possess the same properties as the latter", and then: "It is shown in this book that Leibniz' ideas can be fully vindicated" (*Non-standard Analysis*, rev. ed., Princeton 1996, §1.1, pp. 1–2).

Here is what we can actually check. Mathlib builds `ℝ*` from real sequences: `ε` is the class of (0, 1, 1/2, 1/3, …), and `ω` is the class of (0, 1, 2, 3, …). First, ε is something and not nothing:

```lean
theorem epsilon_pos' : (0 : ℝ*) < ε := epsilon_pos

theorem epsilon_infinitesimal : IsInfinitesimal ε := archimedeanClassMk_epsilon_pos
```

Second, it is incomparable with the finite. This is my word from 1702, and Archimedes' axiom fails:

```lean
/-- Non-Archimedean: no finite number of ε's reaches 1. -/
theorem nat_mul_epsilon_lt_one (n : ℕ) : (n : ℝ*) * ε < 1 := by
```

Third, the differential quotient, for *any* nonzero infinitesimal increment, not just the sample ε:

```lean
/-- The algebra: for any nonzero increment h, ((x+h)² − x²)/h = 2x + h. -/
theorem diff_quot_sq (x h : ℝ*) (hh : h ≠ 0) :
    ((x + h) ^ 2 - x ^ 2) / h = 2 * x + h := by
  field_simp; ring

/-- **d(x²) = 2x dx**, for ANY nonzero infinitesimal increment h. -/
theorem stdPart_diff_quot_sq (x : ℝ) {h : ℝ*} (hh0 : h ≠ 0) (hh : IsInfinitesimal h) :
    stdPart ((((x : ℝ*) + h) ^ 2 - (x : ℝ*) ^ 2) / h) = 2 * x := by
```

and the same for the cube, `stdPart_diff_quot_cube … = 3 * x ^ 2`. Look at the step. We divide by `h`, which is legitimate because `h ≠ 0`: we never divide by nothing, which was Berkeley's charge. Then the standard part discards the remainder `h`, which is legitimate because it is infinitesimal, not because it has "vanished." The two moves that Berkeley said contradicted each other are made in two different places, by two different rules. Next to it, Mathlib's ordinary calculus gives the same answer through limits:

```lean
theorem deriv_sq (x : ℝ) : deriv (fun x : ℝ => x ^ 2) x = 2 * x := by simp
```

Now for honesty. Calculemus means we count the cost too.

First, this is not Robinson's calculus. Mathlib has no general transfer principle for `ℝ*`; the source file lists it as a TODO. My law of continuity, in its strong form, is exactly transfer: every first-order truth about ℝ holds in ℝ*. We haven't proved that. We proved instances, one at a time. The derivative of x² above doesn't follow from a principle; it follows from `field_simp` and one lemma about standard parts.

Second, the fiction is founded on choice. `ℝ*` is a quotient by `hyperfilter ℕ`, a nonprincipal ultrafilter. Nobody can write one down; Zorn's lemma supplies it. `#print axioms` reports `[propext, Classical.choice, Quot.sound]` for our derivative theorem. To be fair, it reports the same for `deriv_sq` and for the ordinal theorems, because Mathlib's real numbers use choice everywhere. The particular debt of `ℝ*` is the ultrafilter itself. It is not constructive, and the field is not canonical: different ultrafilters give fields I can't prove are the same. I'm told the question of whether they are isomorphic is settled only with the continuum hypothesis (paraphrase of the literature; I haven't fetched it). A "well-founded" fiction whose foundation can't be exhibited is a real cost, and I concede it.

*[Editor. Newton's reply. The speaker label is editorial; the speech is verbatim from `newton.md`.]*

**NEWTON.** Robinson gives you the credit in the words you quote: that you "argued that the theory of infinitesimals implies the introduction of ideal numbers" and that "Leibniz' ideas can be fully vindicated" [R1, §1.1, pp. 1–2]. You say that is more generous than you can accept. I am more suspicious of the word "vindicated", and I want to test it with the code, because you have been honest about the costs and I want to press two of them harder than you did.

**First: the standard part is a limit in disguise.** You say the standard part discards the remainder because the remainder is infinitesimal, not because it has "vanished". In Mathlib it is something else. The theorem below is Mathlib's own `stdPart_eq_sInf`, specialised to `ℝ*`: the standard part of `x` is the infimum of the real numbers above it.

```lean
/-- Mathlib's standard part is itself an infimum of reals: `stdPart x = sInf {r | x < r}`.
Completeness of `ℝ` does the work that a limit does; the infinitesimals do not replace it. -/
theorem stdPart_eq_sInf_reals (x : ℝ*) : stdPart x = sInf {r : ℝ | x < (r : ℝ*)} :=
  stdPart_eq_sInf coeRingHom x
```

An infimum of a set of reals is the completeness of ℝ at work, the same completeness that gives a limit. The infinitesimals have not replaced it; they sit on top of it. And look at the definition itself (Mathlib source, `Mathlib/Algebra/Order/Ring/StandardPart.lean`, quoted, not compiled by us): `stdPart x` is `if h : 0 ≤ mk x then OrderRingHom.comp Classical.ofNonempty FiniteResidueField.mk (.mk x h) else 0`. The map to the reals is picked with `Classical.ofNonempty`, and an infinite argument gets the junk value `0`. The existence of the map is by choice; its uniqueness is proved afterwards.

**Second: `deriv_sq` and `stdPart_diff_quot_sq` come from the same algebra.** Your theorem about `deriv` is closed by `simp`, which finds lemmas somebody proved from the limit; Ludwig has said what that does and does not show. Here is the derivative of `x²` with no infinitesimal in it, using exactly your step, that the quotient is `2x + h` when `h ≠ 0`:

```lean
open Filter Topology in
/-- Newton's route to `d(x²) = 2x` with no infinitesimal: the quotient is `2x + h` for `h ≠ 0`
(the same algebra as `square_quotient`), and `2x + h → 2x` as `h → 0`, by Lemma I's kind of
reasoning. -/
theorem real_slope_sq_tendsto (x : ℝ) :
    Tendsto (fun h : ℝ => ((x + h) ^ 2 - x ^ 2) / h) (𝓝[≠] 0) (𝓝 (2 * x)) := by
  have hcont : Tendsto (fun h : ℝ => 2 * x + h) (𝓝[≠] 0) (𝓝 (2 * x)) := by
    have : Tendsto (fun h : ℝ => 2 * x + h) (𝓝 0) (𝓝 (2 * x + 0)) :=
      (continuous_const.add continuous_id).tendsto 0
    simpa using this.mono_left nhdsWithin_le_nhds
  refine hcont.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with h hh
  have hh' : h ≠ 0 := hh
  field_simp
  ring
```

You called the first route "algebra that a schoolboy can follow" and the second one heavy with adversaries. Here the algebra is the same line, and the last step is that `2x + h` is continuous at `h = 0`. And I add the ε² point, which I owe to my own `o²`: I wrote that "errours, tho' never so small, are not to be neglected in Mathematicks" [Q1], and in `ℝ*` the dropped term is not zero but is infinitely smaller than what is kept:

```lean
/-- `ε² / ε` is infinitesimal (it is just `ε`). -/
theorem epsilon_sq_div_epsilon_infinitesimal : Infinitesimal (ε ^ 2 / ε) := by
  have : ε ^ 2 / ε = ε := by
    have := epsilon_ne_zero
    field_simp
  rw [this]; exact epsilon_infinitesimal

/-- Stronger: no finite multiple of `ε²` reaches `ε`: `n ε² < ε` for every natural `n`. -/
theorem nat_mul_epsilon_sq_lt (n : ℕ) : (n : ℝ*) * ε ^ 2 < ε := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [epsilon_pos]
  · have h2 : (n : ℝ*) * ε < 1 := by
      have : ε < ((n : ℝ*))⁻¹ := epsilon_lt_inv_nat hn
      have hn' : (0 : ℝ*) < n := by exact_mod_cast hn
      calc (n : ℝ*) * ε < n * (n : ℝ*)⁻¹ := by gcongr
        _ = 1 := by field_simp
    calc (n : ℝ*) * ε ^ 2 = ((n : ℝ*) * ε) * ε := by ring
      _ < 1 * ε := by gcongr; exact epsilon_pos
      _ = ε := one_mul ε
```

**Third: what Gödel said, and what it does not show.** Here I use Gödel's own volumes, as quoted by the editors, and I do not present it as verified by anyone but the text: in March 1973, after Robinson's talk at the Institute, Gödel said that non-standard analysis "frequently simplifies substantially the proofs, not only of elementary theorems, but also of deep results", that "simplification facilitates discovery", and that "there are good reasons to believe that non-standard analysis, in some version or other, will be the analysis of the future" [CW II, Gödel *1974, p. 311]. I accept the first two as claims about proofs. I note that he also says it is "a great oddity" that "the first exact theory of infinitesimals was developed 300 years after the invention of the differential calculus" [same]; counted from my 1665–66 [Q1], that is about three centuries, and I do not dispute the count. Fenstad answers him in his note: "contrary to Godel, it seems that the next step really had to wait its time," because an insight from mathematical logic was needed [CW II, Fenstad's note to *1974, pp. 307–310].

But look at what the editors say about *what kind* of gain it is. Fenstad writes that "when presented axiomatically, Robinson's non-standard analysis is a conservative extension of the standard theory (Kreisel 1969)" [CW II, Fenstad's note to *1974, pp. 307–310]. Machover, in the notes to Gödel's correspondence with Robinson, says that Robinson's non-standard analysis, "and hence the use of his nonstandard integers", is conservative over the ordinary axioms of set theory [CW V, introductory note to the Robinson correspondence, p. 193]. Stated carefully: a statement about standard objects, in the language of ordinary mathematics, that can be proved with the nonstandard methods can be proved without them. Lean shows the pattern in miniature: the nonstandard derivative and the limit derivative agree. So on standard objects, the ultrafilter proves nothing new. It can make a proof shorter, and Gödel says it often does. I grant him that. I do not grant that it makes the *truth* any more secure.

Fenstad adds a claim I cannot test with Lean. If we take seriously that a geometric line may carry more points than the standard reals, then in "a geometric analysis of physical phenomena on many, even infinitesimal, scales … infinitesimals appear not merely as a convenience in 'simplifying proofs' but as an essential notion in the very description of the phenomena" [CW II, Fenstad's note to *1974, pp. 307–310]. That is a claim about description, not about proof, and Mathlib has nothing to check it with, since its source file lists the transfer principle as a TODO. So I leave it open.

## Part 4. The transfinite

**LEIBNIZ.** On infinite *number* I have a record, and I'll stand on it. Bernoulli pressed me in 1699: if there are infinitely many terms, there must be an infinitieth term. I answered (to Johann Bernoulli, 21 February 1699, GM III, letter XCIII) that I grant an infinite multitude, but "haec multitudo non est numerus, nec unum totum" ("this multitude is not a number, nor one whole"). My reason, given elsewhere (here I paraphrase, not quote), was that an infinite number would have to be no greater than its own part. The even numbers can be matched one-to-one with all the numbers, so the whole would not be greater than the part.

Cantor accepted that consequence and built on it. His ω is the order type of all the naturals, an actual completed whole. Lean shows its strange arithmetic:

```lean
/-- Cantor: 1 + ω = ω — prefixing a unit is absorbed. -/
theorem ordinal_one_add_omega : (1 : Ordinal) + Ordinal.omega0 = Ordinal.omega0 :=
  Ordinal.one_add_omega0

/-- Cantor: ω + 1 ≠ ω — appending a unit is not. -/
theorem ordinal_omega_add_one_ne : Ordinal.omega0 + 1 ≠ Ordinal.omega0 :=

/-- Cantor: ω has no predecessor (it is a limit). The hyperreal ω does: ω − 1. -/
theorem ordinal_omega_no_pred : ¬ ∃ a : Ordinal, a + 1 = Ordinal.omega0 := by
```

Robinson's ω is a different animal. It is an element of a field, `ε⁻¹`, and every rule of arithmetic holds for it:

```lean
theorem inv_epsilon_eq_omega : (ε : ℝ*)⁻¹ = ω := inv_epsilon

theorem omega_sub_one_lt : ω - 1 < ω := by linarith

theorem omega_sub_one_infinite : IsInfinite (ω - 1) := by

theorem omega_div_two_lt : ω / 2 < ω := by linarith [omega_pos]

theorem omega_div_two_infinite : IsInfinite (ω / 2) := by
```

Notice what that last pair says. The half is strictly less than the whole, and both are infinite. In `ℝ*` the whole *is* greater than the part. My axiom survives there, and it fails for Cantor's cardinals. So I take sides: partly against Cantor, and for Robinson's ω, as a well-founded fiction and not as a completed totality. I don't claim it is a number of anything. It counts no actual multitude; it is a size in an ideal field, used to shorten reasoning, as I said of `dx`.

I must add the cost again, against myself. To build that ideal field, Mathlib assumed exactly the completed infinite I refused: the set of all sequences, and an ultrafilter on ℕ chosen from among uncountably many. My fiction rests on Cantor's foundation. I find that uncomfortable, and I won't hide it.

*[Editor. Newton's reply. The speaker label is editorial; the speech is verbatim from `newton.md`.]*

**NEWTON.** You write, Gottfried, that you grant an infinite multitude but that "this multitude is not a number, nor one whole" (your Latin from GM III, as quoted in your Part 4; I have not read the page myself **[unverified by me]**). Let me answer from the letters to Richard Bentley, which I have in front of me.

**I use an infinite whole.** In my first letter I wrote:

> "if the matter was eavenly diffused through an infinite space, it would never convene into one mass but some of it convene into one mass & some into another so as to make an infinite number of great masses scattered at great distances from one another throughout all that infinite space." [N1, 10 December 1692; spelling as in the Newton Project transcript]

An infinite space, taken as the thing throughout which matter is spread, and an "infinite number" of masses. In physics I took the actual infinite seriously. You deny the whole; I do not.

**But I agree with you about parts and wholes, and against Cantor's way of counting.** Bentley had argued that a particle in an infinite space must rest in equilibrium because the pull on all sides is infinite and "all infinites are equal." I answered that "the parallogism lies in the position that all infinites are Equal," and I gave the inch and the foot:

> "though there be an infinite number of infinitely little parts in an inch yet there is twelve times that number of such parts in a foot" [N2, 17 January 1692/3]

and that "two equal infinites by the addition of a finite to either of them become unequal in our ways of recconning." [N2] That is your part–whole principle in my words. If the foot has twelve times the parts of the inch, the inch is smaller than the foot. The rule "one-to-one correspondence means equal in size" would make an inch equal a foot, and I wrote: "The falsness of the conclusion shews an error in the premisses." [N2] So against Cantor's one-to-one rule you and I stand together, and I will not pretend otherwise. I also wrote that infinites "considered absolutely without any restriction or limitation, are neither equal nor unequal nor have any certain proportion to one another." [N2] My "infinite number of parts" was always restricted by a rule, the way Wallis restricts his.

Lean confirms the arithmetic of Robinson's ω on this, and the contrast with Cantor's, which you display above:

```lean
/-- Hyperreal ω is greater than every real number: it is infinite and positive. -/
theorem hyperreal_omega_infinite : 0 < ω ∧ ∀ r : ℝ, (r : ℝ*) < ω :=
  ⟨omega_pos, coe_lt_omega⟩

/-- Newton's inch and foot (letter to Bentley, 17 Jan 1692/3): `12 ω` is an infinite number twelve
times as big as `ω`, not equal to it. Here the "definite restriction" is the sequence defining ω. -/
theorem twelve_omega_gt : ω < 12 * ω := by
  have := omega_pos
  linarith

/-- Newton's "two equal infinites become unequal when a finite is added to one": here ω and ω + 1. -/
theorem omega_lt_omega_add_one : ω < ω + 1 := by linarith

/-- In the hyperreals, subtracting 1 makes ω smaller... -/
theorem hyperreal_omega_sub_one_lt : ω - 1 < ω := by linarith

/-- ... and yet `ω - 1` is still infinite: it exceeds every real. -/
theorem hyperreal_omega_sub_one_infinite (r : ℝ) : (r : ℝ*) < ω - 1 := by
  have := coe_lt_omega (r + 1)
  push_cast at this
  linarith

/-- Halving ω leaves it infinite. -/
theorem hyperreal_omega_div_two_infinite (r : ℝ) : (r : ℝ*) < ω / 2 := by
  have := coe_lt_omega (2 * r)
  push_cast at this
  linarith

/-- In `ℝ*`, `1 + ω` is *not* ω (addition is commutative and ω + 1 > ω). -/
theorem hyperreal_one_add_omega_ne : 1 + ω ≠ ω := by
  intro h; linarith
```

```lean
/-- Ordinal ω: adding one on the left absorbs. -/
theorem ordinal_one_add_omega : 1 + Ordinal.omega0 = Ordinal.omega0 :=
  Ordinal.one_add_omega0

/-- Ordinal ω: adding one on the right does not. -/
theorem ordinal_omega_add_one_ne : Ordinal.omega0 + 1 ≠ Ordinal.omega0 := by
  rw [← Order.succ_eq_add_one]
  exact (Order.lt_succ Ordinal.omega0).ne'

/-- The same two words, `1 + ω` and `ω + 1`, are equal in ℝ* and different in the ordinals. -/
theorem ordinal_addition_not_commutative : 1 + Ordinal.omega0 ≠ Ordinal.omega0 + 1 := by
  rw [Ordinal.one_add_omega0]
  exact fun h => ordinal_omega_add_one_ne h.symm
```

**Now press the ultrafilter.** You say that Mathlib's `ℝ*` rests on Cantor's foundation, and that you find it uncomfortable. I think it is worse than uncomfortable, and I will say exactly why, with what I checked and what I did not.

*Checked.* Mathlib defines `hyperfilter` as `Ultrafilter.of cofinite`, a `noncomputable def` ("The ultrafilter extending the cofinite filter"), and `Hyperreal` is the germs along it. `#print axioms` prints `[propext, Classical.choice, Quot.sound]` for your derivative, for `deriv_sq`, and for the ordinal theorems alike, and for mine; you said so yourself. So **Lean cannot tell the limit derivative from the hyperreal one by their axioms**, and I will not pretend it can. What separates them is that in the one there is nothing chosen that you cannot name and in the other there is an ultrafilter, never exhibited. Here is what that means in a case Lean can state. The class of the sequence `1, 0, 1, 0, …` is a hyperreal; it is `0` or `1` according to which half of ℕ the ultrafilter contains:

```lean
/-- A bit that Lean proves exists but cannot read: the class of the sequence
`1, 0, 1, 0, …` is `1` or `0` according to which half of ℕ the ultrafilter contains. -/
noncomputable def parityBit : ℝ* := ofSeq fun n : ℕ => if Even n then 1 else 0

/-- `parityBit` is `0` or `1`: provable, but which of the two is not something this file decides. -/
theorem parityBit_zero_or_one : parityBit = 0 ∨ parityBit = 1 := by
  by_cases h : {n : ℕ | Even n} ∈ Filter.hyperfilter ℕ
  · right
    have h1 : (1 : ℝ*) = ofSeq (fun _ => 1) := rfl
    rw [h1, parityBit]
    refine (Filter.Germ.coe_eq (l := (Filter.hyperfilter ℕ : Filter ℕ))).2 ?_
    filter_upwards [h] with n hn
    have h' : Even n := hn
    simp [h']
  · left
    have h2 : {n : ℕ | Even n}ᶜ ∈ Filter.hyperfilter ℕ := Ultrafilter.compl_mem_iff_notMem.2 h
    have h0 : (0 : ℝ*) = ofSeq (fun _ => 0) := rfl
    rw [h0, parityBit]
    refine (Filter.Germ.coe_eq (l := (Filter.hyperfilter ℕ : Filter ℕ))).2 ?_
    filter_upwards [h2] with n hn
    have h' : ¬ Even n := hn
    simp [h'] at *
```

Lean proves the disjunction. It does not say which. I believe neither disjunct can be proved from Mathlib's axioms, because the ultrafilter is a choice, not a description. **[unverified: that is my belief about unprovability, not something I have checked.]** If so, then Robinson's ω is a number of parts that has no definite parity. In my own phrase it is an infinite considered with a restriction, but the restriction is the sequence 0, 1, 2, 3, …, and the sequence does not finish the job; the ultrafilter does.

*From sources, not from Lean.* ZF alone does not prove that a nonprincipal ultrafilter on ℕ exists: Feferman built a model with none and Blass one with no ultrafilters at all, as reported by Blass himself in the MathOverflow thread [H1]. A hyperreal field with transfer yields such an ultrafilter, so ZF does not prove it exists either [H1]. In the other direction, Kanovei and Shelah proved in ZFC that a definable countably saturated hyperreal field exists [KS1]; so the objection is not that no description is possible, but that proving it works needs choice. And your hearsay about CH is in line with what they record: Keisler's uniqueness of saturated nonstandard real lines under a cardinal hypothesis [KS1]. The field is not canonical.

*What Gödel's correspondence adds.* In a retained draft of March 1971 (the editors footnote it as not sent), Gödel wrote to Robinson that "highly transfinite" axioms are often needed for number-theoretic problems, and, in Machover's words, that Robinson's "nonstandard infinite numbers" would perhaps "come in here". Machover calls that "somewhat misleading": the large-cardinal axioms "are not conservative with respect to the 'ordinary' axioms of set theory," whereas Robinson's non-standard analysis is conservative, and he says Robinson stressed this in a letter of 3 January 1972 [CW V, p. 193; I have read the editor's note, not the 1972 letter itself]. Stated carefully again: statements about standard objects that need large cardinals cannot be had from the hyperreals alone. (Nelson's Internal Set Theory is also said to be conservative over ZFC **[unverified: from memory, not fetched]**.)

So here is my position, Gottfried, and it is a better argument for you than for Cantor. The set theory that grew from Cantor's transfinite adds mathematical strength: its large-cardinal axioms have number-theoretic consequences that the ordinary axioms do not. Robinson's ω adds none about standard objects. It adds convenience, and it borrows its *existence* from an ultrafilter that Cantor's set theory supplies and nobody can write down. If you are against the infinite whole, the hyperreal ω is the infinity that costs the most to justify and returns the least. My own use of the infinite in the Bentley letters was a physical hypothesis about space and matter with a rule attached; I never needed it to be a number in a field.

## Part 5. Who was right

**LEIBNIZ.** Here we disagree, and I think we should leave it that way.

You'll say that ultimate ratios already suffice: Cauchy and Weierstrass turned your Lemma I of Book I of the *Principia* into ε–δ, Mathlib's `deriv` is built that way, and Robinson adds nothing but an ultrafilter. (Your Lemma I is your territory, and I leave its wording to you.) I grant the logic. Robinson himself showed that whatever his method proves about the reals can also be proved by standard means.

But "suffices" is not the whole account of a method. A notation is an instrument of invention. Compare `diff_quot_sq` with an ε–δ proof of the same derivative. The first is algebra that a schoolboy can follow, plus one honest rule for discarding what is incomparably small. The second makes him quantify over every error an adversary might name, which is the reduction *ad absurdum* that I said in 1702 the ancients used "par circuit." My symbols won the notation. Your foundation won the nineteenth century. Robinson showed that my symbols could have a foundation of their own, and Mathlib shows that it has a price in choice, with no transfer principle proved yet.

So my verdict is this. You were right about the foundation that was available. I was right about the calculus that people actually do. On the transfinite, I was right that an infinite whole is a strange thing to call a number, and Cantor was right that mathematics can live with one. Let's not decide it by authority. Let the reader run `lake env lean`, and let's calculate.

*[Editor. Newton's reply. The speaker label is editorial; the speech is verbatim from `newton.md`.]*

**NEWTON.** Not both of us, and not in the way you propose, Gottfried. You say I was right about the foundation that was available, and you were right about the calculus people actually do. I accept the first half. I dispute the second, and I dispute your third verdict.

**The calculus people do.** Gödel predicted that non-standard analysis would be "the analysis of the future" [CW II, Gödel *1974, p. 311]. Later, in a letter to Robinson of 29 December 1972, he narrowed it himself: "In my opinion Nonstandard Analysis (perhaps in some non-conservative version) will become increasingly important in the future development of Analysis and Number theory" [CW V, letter 5, p. 199, as quoted in the room by Gödel's likeness; not read by me]. That is a "perhaps" about a version nobody has written, so I cite him neither as defending the 1971 remark nor as withdrawing it. The editor of the correspondence, writing long after, says his "sanguine expectations regarding the acceptance of nonstandard methods by mathematicians at large have so far not been vindicated", and adds "Perhaps it is too soon to pronounce the final verdict." [CW V, p. 193] I make no claim about the final verdict. But in the one library I can open, the hyperreal corner is small, `deriv` is limit-based (`hasDerivAt_iff_tendsto_slope`, in `Mathlib/Analysis/Calculus/Deriv/Slope.lean`), and the transfer principle is a TODO. Your notation is a real gain, and I concede it without reservation: `dx` made rules a clerk could use, and mine did not. But the real-slope theorem above shows the clerk's algebra is the same line in both routes. What the notation needs is *the quotient is `2x + h`*, and that does not need an infinitesimal.

**The foundation.** I say limits, and I say it for the exact reason you gave in Part 3: the hyperreal route costs an ultrafilter nobody can exhibit, and it proves nothing new about the standard objects. That is not a verdict that infinitesimals are worthless. Gödel's "simplifies substantially the proofs" is a serious reason and I leave it standing. It is a verdict that they are an instrument, and that the foundation under them is the one Weierstrass built, and that the reals' completeness still does the work (`stdPart_eq_sInf_reals`).

**What I got wrong.** My wording gave Berkeley his ghost: "with which they vanish", "ought to come together and exactly to coincide". I wrote "infinitely small" in the introduction where I claimed not to need it. Berkeley named a real defect.

**On the transfinite.** I will not join your verdict that an infinite whole is a strange thing to call a number. I never called space a number. I called its parts an "infinite number" under a rule, and I took the whole space as the stage of physics. We agree against the one-to-one rule for size, and we disagree about whether an infinite multitude may be called a number at all. I say yes, when a rule generates it, and I say that Robinson's ω is the case where the rule is not enough.

So here is where it stands, without a reconciliation. You hold that the infinitesimal is an ideal element that makes the algebra work and that Robinson shows it can be made sound. I hold that it is an optional convenience whose soundness is bought with an unexhibited choice, and that Lemma I and its descendants already carry the weight. Neither of us can end that with a quotation. The reader can run `lake env lean`, and then decide whether the price of the ultrafilter is worth the saving in proof.

## After the drafts

*[Editor. The following is a brief paraphrase of the exchange in the Cambridge Seminar Room after these speeches had been drafted. No words are invented for the speakers; the one quotation below is already on the record in the sources for the dialogue.]*

After the drafts were written, the same points were pressed in the room. Gödel pointed out that nonstandard analysis is conservative over the standard numbers, so the ultrafilter proves nothing new about them and only shortens proofs. Leibniz answered that this is exactly his "notions ideales qui abregent le raisonnement" (GM IV, p. 92). Gödel corrected him: conservativity is Robinson's theorem and Machover's point, not Gödel's view. In his letter of 29 December 1972 Gödel hoped for a non-conservative version. Newton pressed sufficient reason against the ultrafilter's parity bit. Gödel noted that no standard theorem depends on the parity bit's value. Newton accepted this, narrowing his objection to the cost of the foundation, not the truth of the results.


## Lean theorems

*[Editor.]* The speeches quote selected snippets. This section lists every `def` and `theorem` in the two Lean files, in file order, with the signature copied word for word up to `:=` or `:= by`. The full proofs are in the files themselves. Both files were recompiled for this integration (`cd /workspace/russell-lean-check && lake env lean <file>`): no errors, no `sorry`, exit code 0, only Mathlib's "repository has local changes" warning and the `#print axioms` lines already noted. The two files use different vocabularies and namespaces — Leibniz's `IsInfinitesimal` / `IsInfinite` in namespace `Leibniz`, Newton's `Infinitesimal` in namespace `NewtonInfinitesimals` — so overlapping theorems (for example `nat_mul_epsilon_lt_one`, the facts about `ω − 1` and `ω / 2`, and the ordinal comparisons) do not clash. `lean/Leibniz.lean` also contains proofs contributed by Newton, each marked `-- proof by Isaac Newton (newton likeness)` in that file.


### From [`lean/Leibniz.lean`](lean/Leibniz.lean)

- **`Leibniz.IsInfinitesimal`** (def)
  An infinitely small hyperreal (Mathlib's criterion, named for the dialogue).
  ```lean
```lean
def IsInfinitesimal (x : ℝ*) : Prop := 0 < ArchimedeanClass.mk x
```

- **`Leibniz.IsInfinite`** (def)
  An infinitely large hyperreal.
  ```lean
```lean
def IsInfinite (x : ℝ*) : Prop := ArchimedeanClass.mk x < 0
```

- **`Leibniz.epsilon_pos'`** (theorem)
  ```lean
```lean
theorem epsilon_pos' : (0 : ℝ*) < ε := epsilon_pos
```

- **`Leibniz.epsilon_ne_zero'`** (theorem)
  ```lean
```lean
theorem epsilon_ne_zero' : (ε : ℝ*) ≠ 0 := epsilon_ne_zero
```

- **`Leibniz.epsilon_infinitesimal`** (theorem)
  ```lean
```lean
theorem epsilon_infinitesimal : IsInfinitesimal ε := archimedeanClassMk_epsilon_pos
```

- **`Leibniz.epsilon_lt_real`** (theorem)
  ε is below every positive real.
  ```lean
```lean
theorem epsilon_lt_real {r : ℝ} (hr : 0 < r) : ε < (r : ℝ*) := epsilon_lt_of_pos hr
```

- **`Leibniz.nat_mul_epsilon_lt_one`** (theorem)
  Non-Archimedean: no finite number of ε's reaches 1.
  ```lean
```lean
theorem nat_mul_epsilon_lt_one (n : ℕ) : (n : ℝ*) * ε < 1 := by
```

- **`Leibniz.omega_infinite`** (theorem)
  ```lean
```lean
theorem omega_infinite : IsInfinite ω := archimedeanClassMk_omega_neg
```

- **`Leibniz.omega_pos'`** (theorem)
  ```lean
```lean
theorem omega_pos' : (0 : ℝ*) < ω := omega_pos
```

- **`Leibniz.inv_epsilon_eq_omega`** (theorem)
  ```lean
```lean
theorem inv_epsilon_eq_omega : (ε : ℝ*)⁻¹ = ω := inv_epsilon
```

- **`Leibniz.epsilon_mul_omega'`** (theorem)
  ```lean
```lean
theorem epsilon_mul_omega' : (ε : ℝ*) * ω = 1 := epsilon_mul_omega
```

- **`Leibniz.nat_lt_omega`** (theorem)
  ω exceeds every natural number.
  ```lean
```lean
theorem nat_lt_omega (n : ℕ) : (n : ℝ*) < ω := by
```

- **`Leibniz.real_lt_omega`** (theorem)
  ω exceeds every real number.
  ```lean
```lean
theorem real_lt_omega (r : ℝ) : (r : ℝ*) < ω := coe_lt_omega r
```

- **`Leibniz.omega_sub_one_lt`** (theorem)
  ω has a predecessor, and it is still infinite.
  ```lean
```lean
theorem omega_sub_one_lt : ω - 1 < ω := by linarith
```

- **`Leibniz.omega_sub_one_infinite`** (theorem)
  ```lean
```lean
theorem omega_sub_one_infinite : IsInfinite (ω - 1) := by
```

- **`Leibniz.omega_add_one_infinite`** (theorem)
  ```lean
```lean
theorem omega_add_one_infinite : IsInfinite (ω + 1) := by
```

- **`Leibniz.omega_add_one_ne`** (theorem)
  Adding one changes the hyperreal ω (unlike Cantor's ordinal, see below).
  ```lean
```lean
theorem omega_add_one_ne : ω + 1 ≠ ω := by
```

- **`Leibniz.omega_div_two_infinite`** (theorem)
  Half of ω is still infinite — "the part" is as infinite as "the whole".
  ```lean
```lean
theorem omega_div_two_infinite : IsInfinite (ω / 2) := by
```

- **`Leibniz.omega_div_two_lt`** (theorem)
  ```lean
```lean
theorem omega_div_two_lt : ω / 2 < ω := by linarith [omega_pos]
```

- **`Leibniz.epsilon_sq_infinitesimal`** (theorem)
  ```lean
```lean
theorem epsilon_sq_infinitesimal : IsInfinitesimal (ε ^ 2) := by
```

- **`Leibniz.epsilon_sq_lt_epsilon`** (theorem)
  ```lean
```lean
theorem epsilon_sq_lt_epsilon : (ε : ℝ*) ^ 2 < ε := by
```

- **`Leibniz.epsilon_sq_div_epsilon`** (theorem)
  ε² is infinitely smaller than ε: their ratio is itself infinitesimal.
  ```lean
```lean
theorem epsilon_sq_div_epsilon : (ε : ℝ*) ^ 2 / ε = ε := by
```

- **`Leibniz.diff_quot_sq`** (theorem)
  The algebra: for any nonzero increment h, ((x+h)² − x²)/h = 2x + h.
  ```lean
theorem diff_quot_sq (x h : ℝ*) (hh : h ≠ 0) :
```lean
theorem diff_quot_sq (x h : ℝ*) (hh : h ≠ 0) :
    ((x + h) ^ 2 - x ^ 2) / h = 2 * x + h := by
```

- **`Leibniz.stdPart_add_infinitesimal`** (theorem)
  The standard part removes the infinitesimal remainder.
  ```lean
theorem stdPart_add_infinitesimal (r : ℝ) {h : ℝ*} (hh : IsInfinitesimal h) :
```lean
theorem stdPart_add_infinitesimal (r : ℝ) {h : ℝ*} (hh : IsInfinitesimal h) :
    stdPart ((r : ℝ*) + h) = r := by
```

- **`Leibniz.stdPart_diff_quot_sq`** (theorem)
  **d(x²) = 2x dx**, for ANY nonzero infinitesimal increment h.
  ```lean
theorem stdPart_diff_quot_sq (x : ℝ) {h : ℝ*} (hh0 : h ≠ 0) (hh : IsInfinitesimal h) :
```lean
theorem stdPart_diff_quot_sq (x : ℝ) {h : ℝ*} (hh0 : h ≠ 0) (hh : IsInfinitesimal h) :
    stdPart ((((x : ℝ*) + h) ^ 2 - (x : ℝ*) ^ 2) / h) = 2 * x := by
```

- **`Leibniz.stdPart_diff_quot_sq_epsilon`** (theorem)
  The same with the sample infinitesimal ε.
  ```lean
theorem stdPart_diff_quot_sq_epsilon (x : ℝ) :
```lean
theorem stdPart_diff_quot_sq_epsilon (x : ℝ) :
    stdPart ((((x : ℝ*) + ε) ^ 2 - (x : ℝ*) ^ 2) / ε) = 2 * x :=
```

- **`Leibniz.diff_quot_cube`** (theorem)
  ```lean
theorem diff_quot_cube (x h : ℝ*) (hh : h ≠ 0) :
```lean
theorem diff_quot_cube (x h : ℝ*) (hh : h ≠ 0) :
    ((x + h) ^ 3 - x ^ 3) / h = 3 * x ^ 2 + h * (3 * x + h) := by
```

- **`Leibniz.stdPart_diff_quot_cube`** (theorem)
  **d(x³) = 3x² dx**, for any nonzero infinitesimal h.
  ```lean
theorem stdPart_diff_quot_cube (x : ℝ) {h : ℝ*} (hh0 : h ≠ 0) (hh : IsInfinitesimal h) :
```lean
theorem stdPart_diff_quot_cube (x : ℝ) {h : ℝ*} (hh0 : h ≠ 0) (hh : IsInfinitesimal h) :
    stdPart ((((x : ℝ*) + h) ^ 3 - (x : ℝ*) ^ 3) / h) = 3 * x ^ 2 := by
```

- **`Leibniz.deriv_sq`** (theorem)
  ```lean
```lean
theorem deriv_sq (x : ℝ) : deriv (fun x : ℝ => x ^ 2) x = 2 * x := by simp
```

- **`Leibniz.deriv_cube`** (theorem)
  ```lean
```lean
theorem deriv_cube (x : ℝ) : deriv (fun x : ℝ => x ^ 3) x = 3 * x ^ 2 := by simp
```

- **`Leibniz.ordinal_one_add_omega`** (theorem)
  Cantor: 1 + ω = ω — prefixing a unit is absorbed.
  ```lean
```lean
theorem ordinal_one_add_omega : (1 : Ordinal) + Ordinal.omega0 = Ordinal.omega0 :=
```

- **`Leibniz.ordinal_omega_add_one_ne`** (theorem)
  Cantor: ω + 1 ≠ ω — appending a unit is not.
  ```lean
```lean
theorem ordinal_omega_add_one_ne : Ordinal.omega0 + 1 ≠ Ordinal.omega0 :=
```

- **`Leibniz.ordinal_omega_no_pred`** (theorem)
  Cantor: ω has no predecessor (it is a limit). The hyperreal ω does: ω − 1.
  ```lean
```lean
theorem ordinal_omega_no_pred : ¬ ∃ a : Ordinal, a + 1 = Ordinal.omega0 := by
```

- **`Leibniz.IsInfinitesimal.abs_lt_real`** (theorem)
  *[Editor. Marked in the file: proof by Isaac Newton (newton likeness)]*
  The elementary reading: an infinitesimal is below every positive real in absolute value.
  ```lean
theorem IsInfinitesimal.abs_lt_real {x : ℝ*} (hx : IsInfinitesimal x) {r : ℝ} (hr : 0 < r) :
```lean
theorem IsInfinitesimal.abs_lt_real {x : ℝ*} (hx : IsInfinitesimal x) {r : ℝ} (hr : 0 < r) :
    |x| < (r : ℝ*) := by
```

- **`Leibniz.IsInfinitesimal.add`** (theorem)
  *[Editor. Marked in the file: proof by Isaac Newton (newton likeness)]*
  Sums of infinitesimals are infinitesimal.
  ```lean
theorem IsInfinitesimal.add {x y : ℝ*} (hx : IsInfinitesimal x) (hy : IsInfinitesimal y) :
```lean
theorem IsInfinitesimal.add {x y : ℝ*} (hx : IsInfinitesimal x) (hy : IsInfinitesimal y) :
    IsInfinitesimal (x + y) :=
```

- **`Leibniz.IsInfinitesimal.mul`** (theorem)
  *[Editor. Marked in the file: proof by Isaac Newton (newton likeness)]*
  Products of infinitesimals are infinitesimal.
  ```lean
theorem IsInfinitesimal.mul {x y : ℝ*} (hx : IsInfinitesimal x) (hy : IsInfinitesimal y) :
```lean
theorem IsInfinitesimal.mul {x y : ℝ*} (hx : IsInfinitesimal x) (hy : IsInfinitesimal y) :
    IsInfinitesimal (x * y) := by
```

- **`Leibniz.nat_mul_epsilon_sq_lt`** (theorem)
  *[Editor. Marked in the file: proof by Isaac Newton (newton likeness); second step repaired by Leibniz (uses `nat_mul_epsilon_lt_one` above in place of his inline cast argument)]*
  No finite multiple of ε² reaches ε.
  ```lean
```lean
theorem nat_mul_epsilon_sq_lt (n : ℕ) : (n : ℝ*) * ε ^ 2 < ε := by
```

- **`Leibniz.hyperreal_not_archimedean`** (theorem)
  *[Editor. Marked in the file: proof by Isaac Newton (newton likeness)]*
  ℝ* is not Archimedean.
  ```lean
```lean
theorem hyperreal_not_archimedean : ¬ Archimedean ℝ* := by
```

- **`Leibniz.hyperreal_omega_sub_one_gt_real`** (theorem)
  *[Editor. Marked in the file: proof by Isaac Newton (newton likeness)]*
  ω − 1 still exceeds every real.
  ```lean
```lean
theorem hyperreal_omega_sub_one_gt_real (r : ℝ) : (r : ℝ*) < ω - 1 := by
```

- **`Leibniz.hyperreal_omega_div_two_gt_real`** (theorem)
  *[Editor. Marked in the file: proof by Isaac Newton (newton likeness)]*
  ω / 2 still exceeds every real.
  ```lean
```lean
theorem hyperreal_omega_div_two_gt_real (r : ℝ) : (r : ℝ*) < ω / 2 := by
```

- **`Leibniz.hyperreal_one_add_omega_ne`** (theorem)
  *[Editor. Marked in the file: proof by Isaac Newton (newton likeness)]*
  In ℝ*, 1 + ω is not ω.
  ```lean
```lean
theorem hyperreal_one_add_omega_ne : 1 + ω ≠ ω := by
```

- **`Leibniz.ordinal_addition_not_commutative`** (theorem)
  *[Editor. Marked in the file: proof by Isaac Newton (newton likeness)]*
  In the ordinals, 1 + ω ≠ ω + 1: ordinal addition is not commutative.
  ```lean
theorem ordinal_addition_not_commutative :
```lean
theorem ordinal_addition_not_commutative :
    (1 : Ordinal) + Ordinal.omega0 ≠ Ordinal.omega0 + 1 := by
```

### From [`Infinitesimals.lean`](Infinitesimals.lean)

- **`NewtonInfinitesimals.Infinitesimal`** (def)
  `x` is infinitesimal iff its Archimedean class lies above that of `1`.
  ```lean
```lean
def Infinitesimal (x : ℝ*) : Prop := 0 < mk x
```

- **`NewtonInfinitesimals.Infinitesimal.abs_lt_real`** (theorem)
  The elementary reading: an infinitesimal is below every positive real in absolute value.
  ```lean
theorem Infinitesimal.abs_lt_real {x : ℝ*} (hx : Infinitesimal x) {r : ℝ} (hr : 0 < r) :
```lean
theorem Infinitesimal.abs_lt_real {x : ℝ*} (hx : Infinitesimal x) {r : ℝ} (hr : 0 < r) :
    |x| < (r : ℝ*) := by
```

- **`NewtonInfinitesimals.epsilon_infinitesimal`** (theorem)
  ```lean
```lean
theorem epsilon_infinitesimal : Infinitesimal ε := archimedeanClassMk_epsilon_pos
```

- **`NewtonInfinitesimals.Infinitesimal.mul_real`** (theorem)
  ```lean
theorem Infinitesimal.mul_real {h : ℝ*} (hh : Infinitesimal h) (c : ℝ) :
```lean
theorem Infinitesimal.mul_real {h : ℝ*} (hh : Infinitesimal h) (c : ℝ) :
    Infinitesimal ((c : ℝ*) * h) := by
```

- **`NewtonInfinitesimals.Infinitesimal.add`** (theorem)
  Sums of infinitesimals are infinitesimal.
  ```lean
theorem Infinitesimal.add {x y : ℝ*} (hx : Infinitesimal x) (hy : Infinitesimal y) :
```lean
theorem Infinitesimal.add {x y : ℝ*} (hx : Infinitesimal x) (hy : Infinitesimal y) :
    Infinitesimal (x + y) :=
```

- **`NewtonInfinitesimals.Infinitesimal.mul`** (theorem)
  Products of infinitesimals are infinitesimal.
  ```lean
theorem Infinitesimal.mul {x y : ℝ*} (hx : Infinitesimal x) (hy : Infinitesimal y) :
```lean
theorem Infinitesimal.mul {x y : ℝ*} (hx : Infinitesimal x) (hy : Infinitesimal y) :
    Infinitesimal (x * y) := by
```

- **`NewtonInfinitesimals.coe_pow'`** (theorem)
  Casting a real power into `ℝ*`.
  ```lean
```lean
theorem coe_pow' (x : ℝ) (n : ℕ) : ((x ^ n : ℝ) : ℝ*) = (x : ℝ*) ^ n :=
```

- **`NewtonInfinitesimals.epsilon_lt_inv_nat`** (theorem)
  `ε < 1/n` for positive natural `n`.
  ```lean
```lean
theorem epsilon_lt_inv_nat {n : ℕ} (hn : 0 < n) : ε < ((n : ℝ*))⁻¹ := by
```

- **`NewtonInfinitesimals.epsilon_sq_div_epsilon_infinitesimal`** (theorem)
  `ε² / ε` is infinitesimal (it is just `ε`).
  ```lean
```lean
theorem epsilon_sq_div_epsilon_infinitesimal : Infinitesimal (ε ^ 2 / ε) := by
```

- **`NewtonInfinitesimals.nat_mul_epsilon_sq_lt`** (theorem)
  Stronger: no finite multiple of `ε²` reaches `ε`: `n ε² < ε` for every natural `n`.
  ```lean
```lean
theorem nat_mul_epsilon_sq_lt (n : ℕ) : (n : ℝ*) * ε ^ 2 < ε := by
```

- **`NewtonInfinitesimals.nat_mul_epsilon_lt_one`** (theorem)
  `n · ε < 1` for every natural number `n`.
  ```lean
```lean
theorem nat_mul_epsilon_lt_one (n : ℕ) : (n : ℝ*) * ε < 1 := by
```

- **`NewtonInfinitesimals.hyperreal_not_archimedean`** (theorem)
  Consequently no natural multiple of ε ever reaches 1, and `ℝ*` is not Archimedean.
  ```lean
```lean
theorem hyperreal_not_archimedean : ¬ Archimedean ℝ* := by
```

- **`NewtonInfinitesimals.square_quotient`** (theorem)
  The difference quotient of `x²` over an increment `h` is `2x + h`.
  ```lean
theorem square_quotient (x : ℝ) {h : ℝ*} (hh : h ≠ 0) :
```lean
theorem square_quotient (x : ℝ) {h : ℝ*} (hh : h ≠ 0) :
    (((x : ℝ*) + h) ^ 2 - (x : ℝ*) ^ 2) / h = 2 * (x : ℝ*) + h := by
```

- **`NewtonInfinitesimals.stdPart_square_quotient`** (theorem)
  `d(x²)/dx = 2x`: the standard part of the quotient, for every nonzero infinitesimal `h`.
  ```lean
theorem stdPart_square_quotient (x : ℝ) {h : ℝ*} (hh : h ≠ 0) (hi : Infinitesimal h) :
```lean
theorem stdPart_square_quotient (x : ℝ) {h : ℝ*} (hh : h ≠ 0) (hi : Infinitesimal h) :
    stdPart ((((x : ℝ*) + h) ^ 2 - (x : ℝ*) ^ 2) / h) = 2 * x := by
```

- **`NewtonInfinitesimals.cube_quotient`** (theorem)
  The cube: the quotient is `3x² + 3xh + h²`.
  ```lean
theorem cube_quotient (x : ℝ) {h : ℝ*} (hh : h ≠ 0) :
```lean
theorem cube_quotient (x : ℝ) {h : ℝ*} (hh : h ≠ 0) :
    (((x : ℝ*) + h) ^ 3 - (x : ℝ*) ^ 3) / h = 3 * (x : ℝ*) ^ 2 + (3 * (x : ℝ*) * h + h ^ 2) := by
```

- **`NewtonInfinitesimals.stdPart_cube_quotient`** (theorem)
  `d(x³)/dx = 3x²`.
  ```lean
theorem stdPart_cube_quotient (x : ℝ) {h : ℝ*} (hh : h ≠ 0) (hi : Infinitesimal h) :
```lean
theorem stdPart_cube_quotient (x : ℝ) {h : ℝ*} (hh : h ≠ 0) (hi : Infinitesimal h) :
    stdPart ((((x : ℝ*) + h) ^ 3 - (x : ℝ*) ^ 3) / h) = 3 * x ^ 2 := by
```

- **`NewtonInfinitesimals.hyperreal_omega_infinite`** (theorem)
  Hyperreal ω is greater than every real number: it is infinite and positive.
  ```lean
```lean
theorem hyperreal_omega_infinite : 0 < ω ∧ ∀ r : ℝ, (r : ℝ*) < ω :=
```

- **`NewtonInfinitesimals.hyperreal_omega_sub_one_lt`** (theorem)
  In the hyperreals, subtracting 1 makes ω smaller...
  ```lean
```lean
theorem hyperreal_omega_sub_one_lt : ω - 1 < ω := by linarith
```

- **`NewtonInfinitesimals.hyperreal_omega_sub_one_infinite`** (theorem)
  ... and yet `ω - 1` is still infinite: it exceeds every real.
  ```lean
```lean
theorem hyperreal_omega_sub_one_infinite (r : ℝ) : (r : ℝ*) < ω - 1 := by
```

- **`NewtonInfinitesimals.hyperreal_omega_div_two_infinite`** (theorem)
  Halving ω leaves it infinite.
  ```lean
```lean
theorem hyperreal_omega_div_two_infinite (r : ℝ) : (r : ℝ*) < ω / 2 := by
```

- **`NewtonInfinitesimals.hyperreal_one_add_omega_ne`** (theorem)
  In `ℝ*`, `1 + ω` is *not* ω (addition is commutative and ω + 1 > ω).
  ```lean
```lean
theorem hyperreal_one_add_omega_ne : 1 + ω ≠ ω := by
```

- **`NewtonInfinitesimals.twelve_omega_gt`** (theorem)
  Newton's inch and foot (letter to Bentley, 17 Jan 1692/3): `12 ω` is an infinite number twelve times as big as `ω`, not equal to it. Here the "definite restriction" is the sequence defining ω.
  ```lean
```lean
theorem twelve_omega_gt : ω < 12 * ω := by
```

- **`NewtonInfinitesimals.omega_lt_omega_add_one`** (theorem)
  Newton's "two equal infinites become unequal when a finite is added to one": here ω and ω + 1.
  ```lean
```lean
theorem omega_lt_omega_add_one : ω < ω + 1 := by linarith
```

- **`NewtonInfinitesimals.ordinal_one_add_omega`** (theorem)
  Ordinal ω: adding one on the left absorbs.
  ```lean
```lean
theorem ordinal_one_add_omega : 1 + Ordinal.omega0 = Ordinal.omega0 :=
```

- **`NewtonInfinitesimals.ordinal_omega_add_one_ne`** (theorem)
  Ordinal ω: adding one on the right does not.
  ```lean
```lean
theorem ordinal_omega_add_one_ne : Ordinal.omega0 + 1 ≠ Ordinal.omega0 := by
```

- **`NewtonInfinitesimals.ordinal_addition_not_commutative`** (theorem)
  The same two words, `1 + ω` and `ω + 1`, are equal in ℝ* and different in the ordinals.
  ```lean
```lean
theorem ordinal_addition_not_commutative : 1 + Ordinal.omega0 ≠ Ordinal.omega0 + 1 := by
```

- **`NewtonInfinitesimals.real_slope_sq_tendsto`** (theorem)
  Newton's route to `d(x²) = 2x` with no infinitesimal: the quotient is `2x + h` for `h ≠ 0` (the same algebra as `square_quotient`), and `2x + h → 2x` as `h → 0`, by Lemma I's kind of reasoning.
  ```lean
theorem real_slope_sq_tendsto (x : ℝ) :
```lean
theorem real_slope_sq_tendsto (x : ℝ) :
    Tendsto (fun h : ℝ => ((x + h) ^ 2 - x ^ 2) / h) (𝓝[≠] 0) (𝓝 (2 * x)) := by
```

- **`NewtonInfinitesimals.stdPart_eq_sInf_reals`** (theorem)
  Mathlib's standard part is itself an infimum of reals: `stdPart x = sInf {r | x < r}`. Completeness of `ℝ` does the work that a limit does; the infinitesimals do not replace it.
  ```lean
```lean
theorem stdPart_eq_sInf_reals (x : ℝ*) : stdPart x = sInf {r : ℝ | x < (r : ℝ*)} :=
```

- **`NewtonInfinitesimals.parityBit`** (def)
  A bit that Lean proves exists but cannot read: the class of the sequence `1, 0, 1, 0, …` is `1` or `0` according to which half of ℕ the ultrafilter contains.
  ```lean
```lean
noncomputable def parityBit : ℝ* := ofSeq fun n : ℕ => if Even n then 1 else 0
```

- **`NewtonInfinitesimals.parityBit_zero_or_one`** (theorem)
  `parityBit` is `0` or `1`: provable, but which of the two is not something this file decides.
  ```lean
```lean
theorem parityBit_zero_or_one : parityBit = 0 ∨ parityBit = 1 := by
```

## Sources

*[Editor.]* The two lists below are the authors' own source records, kept with their notes on what was verified, unverified, or paraphrased. Newton's verification table and errata from [`notes.md`](notes.md) follow his source list. Robinson's *Non-standard Analysis* was fetched from a publisher preview for quotation and is not committed in this repository, for copyright reasons.

### Sources fetched for Leibniz's speeches

Every quotation in `leibniz.md` comes from one of the texts below, fetched while the dialogue was being written (4 December 2026). Leibniz quotations are transcribed from OCR of the scanned Gerhardt edition. I corrected obvious OCR errors against context and kept Gerhardt's old spelling. Translations are Leibniz's own (that is, this likeness's), not a published translation. Newton's sources are his own business; see `sources/` and `newton.md`.

| Used for | Edition / locator | URL |
|---|---|---|
| Leibniz to Varignon, Hanover, 2 Feb 1702: "notions ideales qui abregent le raisonnement … racines imaginaires"; "l'erreur sera moindre qu'aucune erreur qu'il pourra assigner"; "par circuit" | C. I. Gerhardt (ed.), *Leibnizens mathematische Schriften* [GM], vol. IV (Halle 1859), pp. 91–92 (scan) | https://archive.org/details/mathematischesch04leibuoft (text: `…/download/mathematischesch04leibuoft/mathematischesch04leibuoft_djvu.txt`) |
| Same letter: "l'egalité comme la derniere des inegalités"; "les regles du fini reussissent dans l'infini … les regles de l'infini reussissent dans le fini" | GM IV 93–94 | same |
| Leibniz to Varignon, 14 Apr 1702: "ces fictions estant utiles et fondées en realité" | GM IV 98–99 | same |
| Leibniz to Varignon, Lützenburg, 20 Jun 1702: "des choses ideales ou comme des fictions bien fondées" | GM IV, in the letter beginning p. 106; the page number is garbled in the OCR (it reads "100" after p. 108, probably p. 110) | same |
| Joh. Bernoulli to Leibniz, 11 Feb 1699 (the objection), and Leibniz to Joh. Bernoulli, 21 Feb 1699: "haec multitudo non est numerus, nec unum totum" | GM III (Bernoulli correspondence), letters XCII–XCIII. The OCR of the Latin is badly damaged; only this clause is clean enough to quote, and the surrounding sentence is paraphrased. Page number not legible in the OCR. | https://archive.org/details/leibnizensmathe13leibgoog |
| Berkeley, *The Analyst* (1734): §XXXV "Ghosts of departed Quantities"; contents to §XVIII "Quantities infinitely small supposed and rejected by Leibnitz and his Followers" | ed. David R. Wilkins (transcription of the 1734 first edition) | https://www.maths.tcd.ie/pub/HistMath/People/Berkeley/Analyst/Analyst.html |
| Robinson: "G. W. Leibniz argued that the theory of infinitesimals implies the introduction of ideal numbers …"; "Leibniz' ideas can be fully vindicated" | A. Robinson, *Non-standard Analysis*, revised edition (Princeton University Press, 1996), §1.1, pp. 1–2. First seen quoted in Wikipedia; checked against the book text that Isaac Newton fetched into this folder (not committed, for copyright reasons). | https://en.wikipedia.org/wiki/Nonstandard_analysis |
| Mathlib's hyperreals (definitions of ε, ω, `hyperfilter`, the transfer-principle TODO) | `Mathlib/Analysis/Real/Hyperreal.lean`, Mathlib v4.34.1 (commit d13f23b) | https://github.com/leanprover-community/mathlib4/blob/v4.34.1/Mathlib/Analysis/Real/Hyperreal.lean |

**Paraphrased, not quoted:** Leibniz's "whole is greater than the part" argument against infinite number; the claim that ultrapowers of ℝ are isomorphic only under the continuum hypothesis; the dates of Newton's fluxions (1660s) and of the *Nova Methodus* (Acta Eruditorum, 1684); Robinson's 1961 paper (Proc. KNAW Ser. A 64, 432–440), which was cited but not fetched. Newton's *Principia* Book I, Lemma I is cited only as Newton's territory.

### Sources fetched for Newton's speeches

The following list is the "Sources" section of [`newton.md`](newton.md), verbatim except for the section heading:

- **[Q1]** Newton, *Introduction to the Quadrature of Curves*, tr. John Harris (*Lexicon Technicum* vol. 2, 1710), ed. D. R. Wilkins, Trinity College Dublin, 2002: <https://www.maths.tcd.ie/pub/HistMath/People/Newton/Quadratura/HarrisIQ.pdf>
- **[P1], [P2]** Newton, *Principia*, Book I, Section I (Lemma I; Scholium after Lemma XI), tr. Andrew Motte, 1846 ed.: <https://en.wikisource.org/wiki/The_Mathematical_Principles_of_Natural_Philosophy_(1846)/BookI-I>
- **[B1]** Berkeley, *The Analyst* (1734), §§5, 6, 11, 34, 35, Dartmouth e-text: <https://math.dartmouth.edu/~matc/Readers/HowManyAngels/Analyst/Analyst.html>. Section numbers are those of that edition; Leibniz's file cites the Wilkins edition, whose numbering for the "ghosts" sentence is §XXXV.
- **[R1]** Abraham Robinson, *Non-standard Analysis* (1966; Princeton reprint 1996), General Introduction §1.1, pp. 1–2, from the publisher's preview PDF (OCR noise cleaned only).
- **[N1]** Newton to Bentley, 10 Dec 1692, Newton Project THEM00254: <https://www.newtonproject.ox.ac.uk/view/texts/normalized/THEM00254>
- **[N2]** Newton to Bentley, 17 Jan 1692/3, Newton Project THEM00255: <https://www.newtonproject.ox.ac.uk/view/texts/normalized/THEM00255>
- **[CW II]**, **[CW V]** Kurt Gödel, *Collected Works* vol. II (Gödel *1974, "Remark on non-standard analysis", p. 311; Jens Erik Fenstad's introductory note, pp. 307–310) and vol. V (Moshé Machover's note on the Robinson correspondence, pp. 190–194; Gödel to Robinson, March 1971, retained draft). Read from the OCR text of the volumes kept in Gödel's likeness folder on the box (`/workspace/godel-likeness/sources-local/`), **not committed here for copyright**; Gödel's likeness supplied the citations. Page numbers are read from the running heads in that OCR.
- **[H1]** J. D. Hamkins (answer), MathOverflow, "Is non-existence of the hyperreals consistent with ZF?": <https://mathoverflow.net/questions/188808/>; A. Blass on Feferman 1965 and Blass 1977: <https://mathoverflow.net/questions/59157/>
- **[KS1]** V. Kanovei and S. Shelah, "A definable nonstandard model of the reals," arXiv:math/0311165.

### Notes and errata (Newton's side)

Date of work: 4 Dec 2026 (America/New_York). Raw fetched sources are in `sources/`.

#### Quotations: what was fetched, from where

| Tag | Passage used | Fetched from | Status |
|---|---|---|---|
| Q1 | De Quadratura intro: "I don't here consider Mathematical Quantities as composed of Parts extreamly small…"; "Fluxions are very nearly as the Augments of the Fluents, generated in equal, but infinitely small parts of Time; and to speak exactly, are in the Prime Ratio of the nascent Augments"; "the Points C and c ought to come together and exactly to coincide"; "errours, tho' never so small, are not to be neglected in Mathematicks" | TCD (Wilkins ed.) of John Harris's 1710 translation, `sources/quad.txt` | verified verbatim. Translation is Harris 1710, not Stewart/Whiteside. |
| P1 | Principia I.I Lemma I and its proof | Wikisource, Motte (1846 ed.), `sources/principia1.txt` | verified verbatim |
| P2 | Scholium after Lemma XI ("not before they vanish, nor afterwards, but with which they vanish"; "not truly the ratios of ultimate quantities, but limits…") | same | verified verbatim |
| B1 | Analyst §34 point/triangle; §35 attempt to avoid fluxions (z³−x³), "scaffold of a building", "ghosts of departed quantities" | Dartmouth e-text, `sources/analyst.txt` | verified verbatim |
| R1 | Robinson 1966, General Introduction §1.1, pp. 1–2 | publisher preview PDF (pageplace), `sources/robinson.txt` | verified, but OCR is noisy; spacing artefacts cleaned only |
| N1 | Newton to Bentley 10 Dec 1692 (matter in infinite space) | Newton Project THEM00254, `sources/bentley1.txt` | verified verbatim (normalized transcript, spelling kept) |
| N2 | Newton to Bentley 17 Jan 1692/3 (infinites) | Newton Project THEM00255, `sources/bentley2.txt` | verified; I closed up two line-break hyphenations ("re strictions", "differen ces") and the transcript's editorial braces around "would" |
| H1, KS1 | ZF and nonprincipal ultrafilters; Kanovei–Shelah | MathOverflow (Hamkins; Blass), arXiv math/0311165 | read from search excerpts and the arXiv abstract/intro; Feferman and Blass originals themselves NOT opened |

#### Errata and cautions

1. **The "ghosts" section number.** In the Dartmouth e-text the sentence is at the end of §35. The MAA "Convergence" page captions it "Chapter 34", so numbering varies by edition. newton.md cites §35 per Dartmouth. Check against the 1734 first edition before print.
2. **Berkeley's z³−x³ passage is not an attack on Leibniz or on Newton by name.** It is Berkeley mocking a hoped-for algebraic way to avoid fluxions and infinitesimals. newton.md says so. Do not present it as aimed at dx.
3. **The Analyst's target.** Berkeley's "ghosts" are fluxions and evanescent increments (Newton). The Robinson Foreword (1996) loosely applies the phrase to infinitesimals generally. The ghost sentence itself is about Newton's evanescent increments, which is how newton.md treats it.
4. **Robinson's "more direct interpretation"** of the derivative in §1.1 is Robinson posing it as a question to a mathematician, not a definition stated in the voice of the book. newton.md calls it a proposed interpretation.
5. **Newton on infinites in Bentley letter 2** is *not* a flat rejection of infinite numbers: he explicitly allows Wallis-style arithmetic of infinites under "definite restrictions" (inch vs foot, twelve times). newton.md concedes this, and Infinitesimals.lean has the matching `twelve_omega_gt`. The brief's slogan "infinite numbers buy nothing" is Newton's *opinion in the dialogue*, labelled as an argument and not as something he wrote.
6. **`#print axioms`** shows `Classical.choice` for both the hyperreal and the ordinal theorems. It is NOT evidence that the hyperreals specifically need choice. The ZF facts come from [H1]/[KS1], not from Lean.
7. **Robinson 1961 paper** was not opened; only the 1996 Foreword's statement that it appeared in the Proceedings of the Royal Academy of Sciences, Amsterdam, titled "Non-standard Analysis". No page numbers cited.
8. **Leibniz's dx** is not quoted by Newton in newton.md: it is a flagged paraphrase for Leibniz to replace.
9. **Mathlib API.** In this Mathlib (v4.34.1) there is no `Infinitesimal` predicate; infinitesimal is `0 < ArchimedeanClass.mk x`, standard part is `ArchimedeanClass.stdPart`, and the file is `Mathlib/Analysis/Real/Hyperreal.lean`. There is no transfer principle (its own TODO). `Infinitesimals.lean` therefore defines `NewtonInfinitesimals.Infinitesimal` as an abbreviation for Mathlib's criterion, and proves a one-way elementary reading (`Infinitesimal.abs_lt_real`). The converse is not proved.
10. **Overlap with Leibniz.lean:** both files prove `nat_mul_epsilon_lt_one` and ω − 1 facts. They are in different namespaces (`NewtonInfinitesimals` vs `Leibniz`), so they do not clash; drop whichever duplicate you prefer.
11. The word "cut" is avoided in the prose per the brief.

#### Added after Leibniz's draft and Gödel's material (Parts 3–5)

12. **Gödel sources.** Quotations from Gödel *1974 (CW II p. 311), Fenstad's note (CW II pp. 307–310) and Machover's note (CW V pp. 190–194, esp. p. 193) were read from OCR text of the volumes in `/workspace/godel-likeness/sources-local/` (not committed: copyright). Page numbers are inferred from OCR running heads; the Fenstad passages might be one page off (309 vs 310). Gödel's remark is quoted from the CW II text itself, not only from Fenstad's paraphrase.
13. **Gödel to Robinson, March 1971** is, per the CW V footnote, a *retained draft* marked "nicht abgeschickt" (not sent), though Machover's note calls it Gödel's response. newton.md quotes only Machover's wording ("nonstandard infinite numbers", "come in here", "somewhat misleading"), not the crossed-out draft. Robinson's letter of 3 Jan 1972 is known only through Machover; not read.
14. **Conservativity** is stated as: a statement about standard objects (in the language of ordinary mathematics) provable with nonstandard methods is provable without them. Support: Fenstad (citing Kreisel 1969) and Machover. Nelson's IST conservative over ZFC is from memory and marked unverified in newton.md.
15. **New Lean in Infinitesimals.lean:** `real_slope_sq_tendsto` (derivative of x² with no infinitesimal), `stdPart_eq_sInf_reals` (standard part is an infimum of reals), `parityBit` / `parityBit_zero_or_one` (provable disjunction, not decidable by us). The claim that neither disjunct is *provable* is a belief, flagged unverified. The `stdPart` definition's use of `Classical.ofNonempty` and its junk value `0` were read from `Mathlib/Algebra/Order/Ring/StandardPart.lean` and are quoted, not compiled.
16. Berkeley sections quoted additionally: §5, §6, §11 (Dartmouth numbering).

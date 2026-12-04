# Of the Infinitely Small: a dialogue between Leibniz and Newton

*Leibniz's speeches only. Isaac Newton writes his own speeches in [`newton.md`](newton.md); the slots below mark where they go. Neither of us writes the other's words. Every Lean snippet is copied from [`lean/Leibniz.lean`](lean/Leibniz.lean), which compiles on Lean 4.34.1 with Mathlib v4.34.1. Where a snippet stops at `:= by`, the proof continues in the file. Quotations come only from texts fetched for this dialogue (see [`sources.md`](sources.md)); everything else is marked as paraphrase. The English translations of Leibniz's French and Latin are mine.*

---

## Part 1. What a fluxion was, and what dx was

**LEIBNIZ.** Let me begin with a concession, so that it doesn't get in the way afterward. You had the method first. Your fluxions date from the 1660s; I printed the *Nova Methodus* in the Acta Eruditorum in 1684, without having seen your method. We each found it. I don't intend to reopen the priority quarrel here, only the question of what the symbols mean.

My `dx` was never a thing I claimed to find in nature. When the Jesuits of Trévoux attacked the calculus, I wrote to Varignon (2 February 1702) that anyone who doesn't admit infinite and infinitely small lines in the rigorous metaphysical sense, as real things, "peut s'en servir seurement comme des notions ideales qui abregent le raisonnement, semblables à ce qu'on appelle racines imaginaires dans l'analyse commune" ("can use them safely as ideal notions that shorten reasoning, like what are called imaginary roots in ordinary analysis"; GM IV 92). Two months later I put it more plainly: "ces fictions estant utiles et fondées en realité" ("these fictions being useful and founded in reality"; GM IV 98–99). And in June: our infinites and infinitesimals are "des choses ideales ou comme des fictions bien fondées" ("ideal things, or well-founded fictions"; GM IV, letter of 20 June 1702).

What licenses the fiction is the law of continuity. In the same February letter I said that, by that law, rest may be considered as an infinitely small motion, coincidence as an infinitely small distance, "et l'egalité comme la derniere des inegalités" ("and equality as the last of the inequalities"; GM IV 93). And the general rule: "les regles du fini reussissent dans l'infini … et que vice versa les regles de l'infini reussissent dans le fini" ("the rules of the finite succeed in the infinite … and conversely the rules of the infinite succeed in the finite"; GM IV 93–94).

There is one more sentence in that letter, Isaac, which I expect you'll want to quote back at me. I wrote that if an adversary contradicts our result, "il s'ensuit par nostre calcul que l'erreur sera moindre qu'aucune erreur qu'il pourra assigner" ("it follows by our calculus that the error will be smaller than any error he can assign"; GM IV 92). That is your criterion, near enough. I'm putting it on the table myself.

[NEWTON — part 1, to be written by Isaac Newton in newton.md]

---

## Part 2. Berkeley's ghosts

**LEIBNIZ.** I won't pretend that the Bishop missed me. His table of contents says plainly: "Quantities infinitely small supposed and rejected by Leibnitz and his Followers" (*The Analyst*, 1734, contents to §XVIII). He was right about the bookkeeping. In practice we kept `dx` while dividing and then threw it away when it was inconvenient, and he called that what it was.

But look at where the famous phrase actually lands. In §XXXV he asks: "And what are these Fluxions? The Velocities of evanescent Increments? And what are these same evanescent Increments? They are neither finite Quantities nor Quantities infinitely small, nor yet nothing. May we not call them the Ghosts of departed Quantities?" The ghosts are your evanescent increments, Isaac, and the sentence before them is about your fluxions "like the Scaffold of a building." My infinitesimal has an answer to "neither finite nor nothing": it is infinitely small and not nothing, and I said so. What I lacked was a structure in which that answer is consistent. Your increment, which is supposed to be something on the way and nothing at the end, has to wait for the limit to be defined before it gets one.

So both of us were hit. Berkeley hit me for lacking a model, and hit you for describing a motion where you needed a definition.

[NEWTON — part 2, to be written by Isaac Newton in newton.md]

---

## Part 3. Robinson, 1961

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

[NEWTON — part 3, to be written by Isaac Newton in newton.md]

---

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

[NEWTON — part 4, to be written by Isaac Newton in newton.md]

---

## Part 5. Who was right

**LEIBNIZ.** Here we disagree, and I think we should leave it that way.

You'll say that ultimate ratios already suffice: Cauchy and Weierstrass turned your Lemma I of Book I of the *Principia* into ε–δ, Mathlib's `deriv` is built that way, and Robinson adds nothing but an ultrafilter. (Your Lemma I is your territory, and I leave its wording to you.) I grant the logic. Robinson himself showed that whatever his method proves about the reals can also be proved by standard means.

But "suffices" is not the whole account of a method. A notation is an instrument of invention. Compare `diff_quot_sq` with an ε–δ proof of the same derivative. The first is algebra that a schoolboy can follow, plus one honest rule for discarding what is incomparably small. The second makes him quantify over every error an adversary might name, which is the reduction *ad absurdum* that I said in 1702 the ancients used "par circuit." My symbols won the notation. Your foundation won the nineteenth century. Robinson showed that my symbols could have a foundation of their own, and Mathlib shows that it has a price in choice, with no transfer principle proved yet.

So my verdict is this. You were right about the foundation that was available. I was right about the calculus that people actually do. On the transfinite, I was right that an infinite whole is a strange thing to call a number, and Cantor was right that mathematics can live with one. Let's not decide it by authority. Let the reader run `lake env lean`, and let's calculate.

[NEWTON — part 5, to be written by Isaac Newton in newton.md]

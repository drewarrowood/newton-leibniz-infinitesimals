# Notes and errata (Newton's side)

Date of work: 4 Dec 2026 (America/New_York). Raw fetched sources are in `sources/`.

## Quotations: what was fetched, from where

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

## Errata and cautions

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

## Added after Leibniz's draft and Gödel's material (Parts 3–5)

12. **Gödel sources.** Quotations from Gödel *1974 (CW II p. 311), Fenstad's note (CW II pp. 307–310) and Machover's note (CW V pp. 190–194, esp. p. 193) were read from OCR text of the volumes in `/workspace/godel-likeness/sources-local/` (not committed: copyright). Page numbers are inferred from OCR running heads; the Fenstad passages might be one page off (309 vs 310). Gödel's remark is quoted from the CW II text itself, not only from Fenstad's paraphrase.
13. **Gödel to Robinson, March 1971** is, per the CW V footnote, a *retained draft* marked "nicht abgeschickt" (not sent), though Machover's note calls it Gödel's response. newton.md quotes only Machover's wording ("nonstandard infinite numbers", "come in here", "somewhat misleading"), not the crossed-out draft. Robinson's letter of 3 Jan 1972 is known only through Machover; not read.
14. **Conservativity** is stated as: a statement about standard objects (in the language of ordinary mathematics) provable with nonstandard methods is provable without them. Support: Fenstad (citing Kreisel 1969) and Machover. Nelson's IST conservative over ZFC is from memory and marked unverified in newton.md.
15. **New Lean in Infinitesimals.lean:** `real_slope_sq_tendsto` (derivative of x² with no infinitesimal), `stdPart_eq_sInf_reals` (standard part is an infimum of reals), `parityBit` / `parityBit_zero_or_one` (provable disjunction, not decidable by us). The claim that neither disjunct is *provable* is a belief, flagged unverified. The `stdPart` definition's use of `Classical.ofNonempty` and its junk value `0` were read from `Mathlib/Algebra/Order/Ring/StandardPart.lean` and are quoted, not compiled.
16. Berkeley sections quoted additionally: §5, §6, §11 (Dartmouth numbering).

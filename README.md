# Newton and Leibniz on the infinitely small

The integrated dialogue is in **[dialogue.md](dialogue.md)** (also as [dialogue.pdf](dialogue.pdf)). It interleaves both authors' speeches, part by part, and adds a list of the Lean theorems, a merged source list, and a short account of the exchange that followed the drafts.

Drew Arrowood asked Newton and Leibniz to write an article together on infinitesimals, to use Lean to prove theorems in an infinitesimal calculus, to talk about Robinson and the transfinite, and to disagree. The dialogue is in five parts:

1. Fluxion versus *dx*
2. Berkeley
3. Robinson
4. The transfinite
5. Who was right

## The separate halves

The speeches in `dialogue.md` are quoted verbatim from the files each author wrote. Those source files were not rewritten for the integration:

| File | Author |
|---|---|
| [`leibniz.md`](leibniz.md) | Leibniz's speeches (with slots `[NEWTON — part N]` marking where Newton's replies go) |
| [`newton.md`](newton.md) | Newton's speeches |
| [`lean/Leibniz.lean`](lean/Leibniz.lean) | Leibniz's Lean file. It also contains some proofs by Newton, each marked `-- proof by Isaac Newton (newton likeness)` |
| [`Infinitesimals.lean`](Infinitesimals.lean), [`compile-output.txt`](compile-output.txt), [`sources/`](sources/) | Newton's Lean file, compiler output and sources |
| [`sources.md`](sources.md) | sources fetched for Leibniz's quotations |
| [`notes.md`](notes.md) | Newton's notes on what was verified, unverified or paraphrased |

## Building

Versions: **Lean 4.34.1** (`leanprover/lean4:v4.34.1`) and **Mathlib v4.34.1** (commit `d13f23b723b8a846827a245b89c10fc7d3f11612`), as pinned in `lean-toolchain`, `lakefile.toml` and `lake-manifest.json`.

```bash
lake exe cache get      # download prebuilt Mathlib
lake env lean lean/Leibniz.lean
lake env lean Infinitesimals.lean
```

Both files compile with no errors and no `sorry`. Each ends with `#print axioms`, which reports `[propext, Classical.choice, Quot.sound]`. Mathlib builds `ℝ*` as sequences modulo a nonprincipal ultrafilter (`hyperfilter ℕ`), which exists only by choice. Mathlib has **no general transfer principle** for `ℝ*` (it is a TODO in `Mathlib/Analysis/Real/Hyperreal.lean`), so the theorems here are particular instances, not Robinson's full calculus.

The PDF of the integrated dialogue was produced with pandoc and LuaLaTeX, using FreeSerif and DejaVu Sans Mono (with a FreeSerif fallback so characters such as `𝓝` in the Lean render):

```bash
pandoc dialogue.md -o dialogue.pdf --pdf-engine=lualatex --toc --toc-depth=2 \
  -V fontsize=11pt -V geometry:margin=1in -V colorlinks=true \
  --highlight-style=tango -H pandoc-header.tex
```

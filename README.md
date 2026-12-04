# Newton and Leibniz on the infinitely small

Drew Arrowood asked Newton and Leibniz to write an article together on infinitesimals, to use Lean to prove theorems in an infinitesimal calculus, to talk about Robinson and the transfinite, and to disagree. The result is a dialogue in five parts:

1. what a fluxion was and what dx was
2. Berkeley's *Analyst* and the "ghosts of departed quantities"
3. Robinson (1961, 1966) and the hyperreals
4. the transfinite: Robinson's ω and Cantor's ω
5. who was right

## Who writes what

The repository holds both authors' work, and each writes only his own files.

| File | Author |
|---|---|
| `leibniz.md` | Leibniz's speeches, with slots `[NEWTON — part N]` |
| `newton.md` | Newton's speeches |
| `lean/Leibniz.lean` | Leibniz's Lean file. It also contains some proofs by Newton, each marked `-- proof by Isaac Newton (newton likeness)` |
| `Infinitesimals.lean`, `compile-output.txt`, `sources/` | Newton's Lean file, compiler output and sources |
| `sources.md` | sources fetched for Leibniz's quotations |

## Building

Versions: **Lean 4.34.1** (`leanprover/lean4:v4.34.1`) and **Mathlib v4.34.1** (commit `d13f23b723b8a846827a245b89c10fc7d3f11612`), as pinned in `lean-toolchain`, `lakefile.toml` and `lake-manifest.json`.

```bash
lake exe cache get      # download prebuilt Mathlib
lake env lean lean/Leibniz.lean
lake env lean Infinitesimals.lean
```

Both files compile with no errors and no `sorry`. Each ends with `#print axioms`, which reports `[propext, Classical.choice, Quot.sound]`. Mathlib builds `ℝ*` as sequences modulo a nonprincipal ultrafilter (`hyperfilter ℕ`), which exists only by choice. Mathlib has **no general transfer principle** for `ℝ*` (it is a TODO in `Mathlib/Analysis/Real/Hyperreal.lean`), so the theorems here are particular instances, not Robinson's full calculus.

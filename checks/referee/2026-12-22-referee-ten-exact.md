# Referee report: `AstraSquares.ten_tiles_exactly : AstraSquares.TenTilesExactly` (adversarial, 2026-12-22)

**REFEREE: NOT BROKEN**

The claim: an n x n square can be cut into exactly 10 pairwise incomparable integer rectangles iff n >= 29, stated as the frozen `AstraSquares.TenTilesExactly` (`ExactStatement.lean`, sha256 b6c7dbd7...349da; `Defs.lean`, sha256 be0d3874...ffb5). I rebuilt the whole import closure from source in my own folder. I then checked the finished proof twice more: once by replaying it into a fresh Lean kernel environment, and once with a second, independent kernel (nanoda). I read the completeness proof and the join lemmas, and compared the candidate lists with the C program. I found nothing that breaks the claim. All referee files are under `~/data/astra-math/rebuild-ten-referee` (driver, receipts, logs, `check/`, `nanoda/`).

## Findings

1. **[checked-ok] Own rebuild from source, statement and axioms.**
   - **Setup.** The build folder `~/data/astra-math/rebuild-ten-referee` did not exist before this run. I used my own driver, `driver/referee_rebuild.py` (sha256 8f185cbe...4f5de6). It follows the Planner's script, with four changes: oleans, logs and receipts all stay inside my folder; Lean runs under `nice -n 15`; concurrency is 3 until side 9 reported `complete`, then 6, with a 30 GB memory guard; and imports are parsed with comments stripped.
   - **LEAN_PATH.** Three kinds of entry: the nine shared package lib dirs (resolved to `~/data/astra-math/lake/packages/*/.lake/build/lib/lean`), my `lib/`, and the toolchain `lib/lean`.
   - **Result.** 869 of 869 closure modules built, 0 failed. There are 869 oleans, each with its own receipt, and each olean hash matches its receipt. Builds ran from 03:19 to 10:56 Rio (25.8 h summed module wall time).
   - **Axioms.** The compile log of `AstraSquares/TenExactly.lean` prints `'AstraSquares.ten_tiles_exactly' depends on axioms: [propext, Classical.choice, Quot.sound]`.
   - **Final check** (`check/final_check.lean`, compiled against my build only):
     - `#print AstraSquares.TenTilesExactly` gives `∀ (n : ℕ), (∃ T, AstraMath.Incomparable.IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 10) ↔ 29 ≤ n`.
     - `#check` gives `AstraSquares.ten_tiles_exactly : AstraSquares.TenTilesExactly`, and `#print axioms` gives the same three axioms.
     - The statement, elaborated again inside the check file without `ExactStatement.lean`, is equal to `TenTilesExactly` by `rfl`. The type of the theorem is literally the constant `AstraSquares.TenTilesExactly`.
     - `Box`, `Cell`, `Box.corner`, `Box.side`, `Box.Contains`, `Box.Inside`, `Fits`, `Incomparable`, `Box.Disjoint` and `IsIncomparableTilingIn` all come from module `AstraMath.Incomparable.Defs`. Their printed bodies are the frozen ones.
   - The olean of `TenExactly` has sha256 5a4915d3...a911c9.

2. **[checked-ok] Frozen files and source integrity.**
   - Both frozen hashes match.
   - I hashed all 869 closure sources before the build. Each receipt records the source hash at compile time, and I hashed again after the build. The three sets of hashes agree, so no source changed during the run.
   - 854 of these files appear in the authors' `results/phaseB1/source-hashes.json`, all with equal hashes. The other 15 are Phase A or earlier files, which that list does not cover.

3. **[checked-ok] Closure scan: forbidden tokens and shadowing.** I scanned all 869 files.
   - **No forbidden constructs.** There is no `sorry`, `admit`, `native_decide`, `bv_decide`, `ofReduceBool`, `implemented_by` or `unsafe`, and no `set_option debug`. There are no macros, syntax, notation, elaborators or attributes; no `#eval`, `run_cmd` or `initialize`; no `opaque` or `partial`; and no `import Lean`.
   - **Benign token hits.** Every `axiom` hit is a `#print axioms` line or a doc comment. The only `extern` hit is the word "external" in a `TenStatement.lean` comment.
   - **Options.** The only `set_option` lines are `maxRecDepth 1000000` and `maxHeartbeats 0` (849 files) and `maxHeartbeats 4000000 in` (12).
   - **Namespaces.** Every file uses only the namespaces `AstraSquares`, `AstraSquares.Exact` and `AstraMath.Incomparable`, and `open AstraMath.Incomparable`.
   - **No shadowing.** The frozen notions are declared only in `Defs.lean`. `Shapes.lean` adds a new `Box.cells`, which clashes with nothing. `TenTilesExactly` is declared only in `ExactStatement.lean`. `TenExactly.lean` states exactly `theorem ten_tiles_exactly : TenTilesExactly`, and the kernel-level check in finding 1 confirms it.

4. **[checked-ok] Re-check in a fresh Lean kernel environment** (`check/replay_cone.lean`).
   - **What it does.** It collects the full dependency cone of `ten_tiles_exactly`: 67,147 constants. It then sends them to the kernel again, in an empty environment, through `Lean.Kernel.Environment.replay`.
   - **What was re-checked.**
     - 6,590 Init, Std, Batteries and Mathlib constants.
     - 23,141 project constants: the completeness proof, the candidate tables including the side-28 split equalities, every join theorem with its kernel-computed `choices` length, the side-27 and side-28 assembly, and the positive half.
   - **What was assumed.** The 37,416 theorems of the 491 chunk modules entered as axioms with their stored types: 18,708 shard theorems, plus 18,708 `._proof_` auxiliaries that carry the `decide +kernel` work. My build had just compiled these from source, so the kernel had already checked them.
   - **Result.** Replay OK in 1,107 s. The only genuine axioms in the cone are `propext`, `Classical.choice` and `Quot.sound`.
   - **Why it matters.** This rules out environment hacking. It also re-checks every Mathlib constant the proof actually uses, instead of trusting the prebuilt package oleans.
   - **Pilot on the positive half.** The same replay, run on `ten_tiles_from_29` alone (5,338 constants), passed in 6 s.

5. **[checked-ok] Second, independent kernel (nanoda_bin 0.4.31, shipped in the v4.37.1 toolchain).**
   - **Input.** I exported the cone with `leanexport AstraSquares.TenExactly -- AstraSquares.ten_tiles_exactly`: 67,436 declarations, 110 MB.
   - **Assumed versus kept.** 37,016 chunk declarations became axioms (`nanoda/assume_shards.py`). I kept as theorems 200 randomly sampled shard theorems with their auxiliaries (seed 20261222): 40 of the 731 at side 27 and 160 of the 17,977 at side 28.
   - **Settings.** `unpermitted_axiom_hard_error: true`, `nat_extension: true`. Permitted axioms: the three standard ones plus the converted names.
   - **Result.** `Checked 67436 declarations with no errors`, in 1,231 CPU s. Its pretty-print of `TenTilesExactly` matches the frozen statement.
   - **Earlier pilots.** Module `Pack28.S167M00` with nothing assumed (58 shards): no errors, 156 CPU s, about Lean's own speed. The positive half alone: 5,552 declarations, no errors.
   - **Coverage.** Everything except 18,508 leaf shards has now been accepted by two independent kernels. Those leaves were checked by the Lean kernel in my build.

6. **[checked-ok] Reading of the completeness proof and the join lemmas.** No lemma is weaker than its name or its use requires.
   - **Contract.** `RejectionBridge` (`Interface.lean`) asks for, from any tiling with `T.card = k`, an `R ∈ candidates n k` with:
     - `R.toFinset = T.image shape`, `R.length = k` and `R.Nodup`;
     - `packingSearch n R = true`.

     `candidateCompleteness` proves exactly the first part with no hypotheses. `packingSearch_of_tiling` proves the second through `anchorSearch_complete`.
   - **Completeness proof.**
     - The shapes are `(1, min a b, max a b)` (`slab_shape`).
     - Sorting by short side plus incomparability gives strictly increasing short sides and strictly decreasing long sides. Equal short sides are excluded because `(1,s,l)` and `(1,s,l')` are comparable.
     - The room test, the lower area bound and the upper area bound are each proved by induction, using one-step recursions and monotonicity (`room_of_chain`, `lower_le_area`, `area_le_upper`).
     - `mem_chooseCandidates` takes the pruned branch (`pruneLower = true`) through `Or.inr`, so the production enumerator, not a weakened one, is shown complete.
     - The area identity uses `tilingIn_volume`, a cell count proved for any rectangular container.
   - **Search.**
     - `anchorSearch` returns `true` when fuel runs out or the free mask is empty, so `false` is reachable only by refuting every branch.
     - It drops every piece of the placed shape, so each shape is used at most once. That matches the distinctness of the shapes, and the completeness proof handles the filter through `Set.InjOn shape`.
   - **`RangeSplit.lean`.**
     - `rangeFalse` is a conjunction over `List.range' a (b-a)`.
     - `rangeFalse_append` requires `a ≤ b ≤ c`.
     - `false_of_rangeFalse_len` requires the range to cover `[0, m)`, with `m = (S.choices d).length` computed by the kernel in each join.
     - The fallback `child i = S` for an index out of range never matters, because the ranges are bounded by that checked length.
   - **`CandidateSplit.lean`.** `chooseCandidates_eq_firstLevel` and `chooseCandidates_split` are exact equalities. Each side-28 table is then compared with its literal by `decide +kernel`.
   - **`TenNegative.lean`.** It splits `¬ 29 ≤ n` into `n ≤ 27` or `n = 28` with `omega`. It uses `candidates_10_eq_nil`, `candidates_27_10` with `packing27_all`, and `candidates_28_10` with `packing28_all`. The other direction is `ten_tiles_from_29`.

7. **[checked-ok] Cross-check against the C program `referee/ten/setsearch.c`.**
   - **Same lists.** I recompiled it in scratch with a patch that prints each set. For side 27 its 7 sets, and for side 28 its 167 sets, are identical to the Lean literals `cand27` and `cand28`: element by element and in the same order.
   - **Same sets in the packing files.** The per-set lists in `Pack27/S*Defs` and `Pack28/S*Defs` equal `cand27` and `cand28` in order. The kernel also checks this, through `cand27_eq_sets` and `cand28_eq_sets`.
   - **Areas.** Every set has area n².
   - **Smaller sides.** The C program finds 0 sets at n = 20, 24, 25 and 26.
   - **Tiling search.** Its own search finds 0 tilings at 27 (1,511,930 nodes) and at 28 (36,471,606 nodes), matching the B1 report's node totals. It finds 8 at 29.

8. **[checked-ok] Process risk: the authors' runner skipping modules.** This is irrelevant here, and my build reused none of the authors' outputs.
   - My build folder was new.
   - `lean-squares/.lake/build` (a symlink to `~/data/astra-math/squares-lake`) was never on LEAN_PATH.
   - No package lib dir contains an `AstraSquares` or `AstraMath` module.
   - `findOLean` in the final check resolves the project modules to my `lib/`.
   - The final check loaded 869 Astra modules, matching my 869 receipts.
   - Provenance of Mathlib: the package is clean at the manifest revision 58f6e1ab (tag v4.37.1), and its oleans came from the official cache (`cache-get.log`).

9. **[minor] The Planner's `rebuild_ten.py`.**
   - It writes logs and receipts into `results/rebuild/`, not into the build folder. I did not run it, so as not to write outside my allowed paths.
   - Its import parser stops at the first line that is neither an import nor a `--` comment, so a file opening with a block comment would lose its imports. No closure file does this; I checked. Such a miss could only make a build fail, never pass wrongly.
   - It uses `nice -n 10`.

   None of this affects soundness.

10. **[minor] Run conditions.**
    - **Priority.** The shell here starts at niceness 5, so `nice -n 15` ran my Lean processes at niceness 20: lower priority than asked, never higher.
    - **Sleep on battery.** The Mac was on battery and slept for about 25 minutes, around 08:50 to 09:20, despite `caffeinate -s`, which holds only on AC power. I added `caffeinate -i` watchers for my driver, the replay and nanoda. The results are unaffected, but the Planner's rebuild was probably paused too.
    - **Limits respected.** At most 3 Lean processes of mine until side 9 reported complete (about 09:09). For the test runs I lowered the driver to 2 first. After that, at most 6 counting nanoda threads. RSS of my processes peaked at about 27 GB.

11. **[minor] Cosmetic warnings only.** All 869 logs are free of errors and of "declaration uses sorry". There are linter warnings in three files:
    - `TenWitnesses`: unused `<;> omega`.
    - `Defs`: duplicated namespace in `Incomparable.Incomparable`.
    - `Shapes`: an unused simp argument.

## Residual risks

- **Trust in the Lean kernel for the unsampled leaves.** The 18,508 leaf shards that were not sampled rest on the Lean v4.37.1 kernel alone. That includes its GMP-accelerated `Nat` bitwise operations on the 729- and 784-bit masks. nanoda agreed on all 200 sampled leaves and on everything else. The C tiling searches independently find no tiling at 27 or 28.
- **Toolchain binaries are trusted as installed** (`lean`, `leanexport`, `nanoda_bin`). The Mathlib constants used by the proof were re-checked by two kernels. Their meaning (for example `Finset.card` or `![...]`) relies on the package being genuine Mathlib, which the clean checkout at the tagged revision supports.
- **Modelling choices in the frozen statement.** Tiles are integer-lattice boxes of height one in `![n, n, 1]`. `Fits` ranges over all six axis permutations, which for height-one boxes is the same as planar quarter turns (sorted triples `(1, s, l)`; see `fits_iff_sorted`). The step from real-valued to integer tilings is not formalised; the claims register already says this. The statement passed two blind reviews; I found no issue with it.
- **The C cross-check shares design with the Lean enumerator.** It comes from the project's earlier referee and uses the same bound design. Its agreement is a consistency check. Completeness itself rests on the kernel-checked `candidateCompleteness`, not on the C program.

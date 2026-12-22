# Planner verification: ten tiles (2026-12-21, about 03:55 Rio)

My own checks of the Claude subagent's ten-tile result, run outside the subagent's files.

| check | how | result |
|---|---|---|
| family n = 34..300 | my own checker re-derives the 10 tiles from t = n − 34 and tests inside, disjoint, cover, pairwise incomparable, card 10 | all 267 valid |
| witnesses n = 29..33 | read from `witnesses-29-33.jsonl`, same checker | all 5 valid |
| clean rebuild | fresh copy of `lean-squares/` in scratchpad, `lake build` of the Ten modules | build completed |
| statement | `#print AstraSquares.TenTilesFrom29` | `∀ (n : ℕ), 29 ≤ n → ∃ T, AstraMath.Incomparable.IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 10` |
| axioms | `#print axioms` on `ten_tiles_from_29`, `tenTilesFrom29_proved` | `[propext, Classical.choice, Quot.sound]` for both |
| forbidden tokens | grep of `Ten*.lean` for sorry, admit, axiom, native_decide, bv_decide, ofReduceBool, implemented_by, extern | none |
| Defs identity | sha256 of `AstraMath/Incomparable/Defs.lean` | `be0d3874c85540325b1c96535bdfaf4393ea71680406640b2f3f5908abb3ffb5` (frozen) |
| theorem type | `Ten.lean:23` | `tenTilesFrom29_proved : TenTilesFrom29` |
| n = 28 negative | `n28-comparison.json` | program 2: 16 eight-tile, 48 nine-tile, 0 ten-tile tilings; same as program 1 |

Verdict: the positive half is proved to the acceptance bar once both statement reviews agree (they do: see
`statement-review/RESULT.md`). Adversarial referee next.

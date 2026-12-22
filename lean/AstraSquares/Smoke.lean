import AstraMath.Incomparable.Defs
open AstraMath.Incomparable
-- Smoke test: the frozen definitions load; a container of shape n x n x 1 is expressible.
example : (![3, 3, 1] : Cell) 2 = 1 := by decide

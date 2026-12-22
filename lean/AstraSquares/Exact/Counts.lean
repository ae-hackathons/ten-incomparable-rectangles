import AstraSquares.Exact.Candidates
namespace AstraSquares.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
#eval (27, 10, (candidates 27 10).length, decide ((candidates 27 10).length = 7))
#eval (28, 10, (candidates 28 10).length, decide ((candidates 28 10).length = 167))
#eval (29, 10, (candidates 29 10).length, decide ((candidates 29 10).length = 971))
#eval (22, 9, (candidates 22 9).length, decide ((candidates 22 9).length = 0))
#eval (23, 9, (candidates 23 9).length, decide ((candidates 23 9).length = 2))
#eval (24, 9, (candidates 24 9).length, decide ((candidates 24 9).length = 50))
#eval (25, 9, (candidates 25 9).length, decide ((candidates 25 9).length = 257))
#eval (26, 9, (candidates 26 9).length, decide ((candidates 26 9).length = 956))
#eval (27, 9, (candidates 27 9).length, decide ((candidates 27 9).length = 3023))
#eval (28, 9, (candidates 28 9).length, decide ((candidates 28 9).length = 8677))
#eval (27, 8, (candidates 27 8).length, decide ((candidates 27 8).length = 20819))
end AstraSquares.Exact

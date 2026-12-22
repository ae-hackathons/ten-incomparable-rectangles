import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s56R : List Shape := [(1,1,27),(1,2,26),(1,3,22),(1,4,19),(1,5,16),(1,6,15),(1,7,14),(1,8,12),(1,9,11),(1,10,10)]
def p28s56 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s56R⟩
def p28s56_1 : AnchorState := p28s56.child ![28,28,1] 1
def p28s56_3 : AnchorState := p28s56.child ![28,28,1] 3
def p28s56_5 : AnchorState := p28s56.child ![28,28,1] 5
def p28s56_7 : AnchorState := p28s56.child ![28,28,1] 7
def p28s56_9 : AnchorState := p28s56.child ![28,28,1] 9
def p28s56_10 : AnchorState := p28s56.child ![28,28,1] 10
def p28s56_11 : AnchorState := p28s56.child ![28,28,1] 11
def p28s56_13 : AnchorState := p28s56.child ![28,28,1] 13
def p28s56_14 : AnchorState := p28s56.child ![28,28,1] 14
def p28s56_15 : AnchorState := p28s56.child ![28,28,1] 15
def p28s56_16 : AnchorState := p28s56.child ![28,28,1] 16
def p28s56_17 : AnchorState := p28s56.child ![28,28,1] 17
def p28s56_18 : AnchorState := p28s56.child ![28,28,1] 18
def p28s56_1_1 : AnchorState := p28s56_1.child ![28,28,1] 1
def p28s56_1_3 : AnchorState := p28s56_1.child ![28,28,1] 3
def p28s56_3_0 : AnchorState := p28s56_3.child ![28,28,1] 0
def p28s56_3_2 : AnchorState := p28s56_3.child ![28,28,1] 2
def p28s56_5_0 : AnchorState := p28s56_5.child ![28,28,1] 0
def p28s56_5_1 : AnchorState := p28s56_5.child ![28,28,1] 1
end AstraSquares.Exact

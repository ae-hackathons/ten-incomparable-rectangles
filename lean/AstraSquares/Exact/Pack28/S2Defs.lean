import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s2R : List Shape := [(1,1,28),(1,2,27),(1,3,25),(1,4,18),(1,5,17),(1,6,14),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s2 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s2R⟩
def p28s2_0 : AnchorState := p28s2.child ![28,28,1] 0
def p28s2_1 : AnchorState := p28s2.child ![28,28,1] 1
def p28s2_2 : AnchorState := p28s2.child ![28,28,1] 2
def p28s2_3 : AnchorState := p28s2.child ![28,28,1] 3
def p28s2_5 : AnchorState := p28s2.child ![28,28,1] 5
def p28s2_7 : AnchorState := p28s2.child ![28,28,1] 7
def p28s2_9 : AnchorState := p28s2.child ![28,28,1] 9
def p28s2_11 : AnchorState := p28s2.child ![28,28,1] 11
def p28s2_12 : AnchorState := p28s2.child ![28,28,1] 12
def p28s2_13 : AnchorState := p28s2.child ![28,28,1] 13
def p28s2_14 : AnchorState := p28s2.child ![28,28,1] 14
def p28s2_15 : AnchorState := p28s2.child ![28,28,1] 15
def p28s2_16 : AnchorState := p28s2.child ![28,28,1] 16
def p28s2_17 : AnchorState := p28s2.child ![28,28,1] 17
def p28s2_18 : AnchorState := p28s2.child ![28,28,1] 18
def p28s2_0_1 : AnchorState := p28s2_0.child ![28,28,1] 1
def p28s2_0_3 : AnchorState := p28s2_0.child ![28,28,1] 3
def p28s2_0_5 : AnchorState := p28s2_0.child ![28,28,1] 5
def p28s2_0_7 : AnchorState := p28s2_0.child ![28,28,1] 7
def p28s2_1_0 : AnchorState := p28s2_1.child ![28,28,1] 0
def p28s2_1_1 : AnchorState := p28s2_1.child ![28,28,1] 1
def p28s2_1_3 : AnchorState := p28s2_1.child ![28,28,1] 3
def p28s2_2_0 : AnchorState := p28s2_2.child ![28,28,1] 0
def p28s2_3_0 : AnchorState := p28s2_3.child ![28,28,1] 0
def p28s2_3_2 : AnchorState := p28s2_3.child ![28,28,1] 2
def p28s2_5_0 : AnchorState := p28s2_5.child ![28,28,1] 0
def p28s2_5_1 : AnchorState := p28s2_5.child ![28,28,1] 1
end AstraSquares.Exact

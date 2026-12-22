import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s5R : List Shape := [(1,1,28),(1,2,27),(1,3,23),(1,4,18),(1,5,17),(1,6,15),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s5 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s5R⟩
def p28s5_0 : AnchorState := p28s5.child ![28,28,1] 0
def p28s5_1 : AnchorState := p28s5.child ![28,28,1] 1
def p28s5_2 : AnchorState := p28s5.child ![28,28,1] 2
def p28s5_3 : AnchorState := p28s5.child ![28,28,1] 3
def p28s5_5 : AnchorState := p28s5.child ![28,28,1] 5
def p28s5_7 : AnchorState := p28s5.child ![28,28,1] 7
def p28s5_9 : AnchorState := p28s5.child ![28,28,1] 9
def p28s5_11 : AnchorState := p28s5.child ![28,28,1] 11
def p28s5_12 : AnchorState := p28s5.child ![28,28,1] 12
def p28s5_13 : AnchorState := p28s5.child ![28,28,1] 13
def p28s5_14 : AnchorState := p28s5.child ![28,28,1] 14
def p28s5_15 : AnchorState := p28s5.child ![28,28,1] 15
def p28s5_16 : AnchorState := p28s5.child ![28,28,1] 16
def p28s5_17 : AnchorState := p28s5.child ![28,28,1] 17
def p28s5_18 : AnchorState := p28s5.child ![28,28,1] 18
def p28s5_0_1 : AnchorState := p28s5_0.child ![28,28,1] 1
def p28s5_0_3 : AnchorState := p28s5_0.child ![28,28,1] 3
def p28s5_0_5 : AnchorState := p28s5_0.child ![28,28,1] 5
def p28s5_0_7 : AnchorState := p28s5_0.child ![28,28,1] 7
def p28s5_1_0 : AnchorState := p28s5_1.child ![28,28,1] 0
def p28s5_1_1 : AnchorState := p28s5_1.child ![28,28,1] 1
def p28s5_1_3 : AnchorState := p28s5_1.child ![28,28,1] 3
def p28s5_1_5 : AnchorState := p28s5_1.child ![28,28,1] 5
def p28s5_2_0 : AnchorState := p28s5_2.child ![28,28,1] 0
def p28s5_3_0 : AnchorState := p28s5_3.child ![28,28,1] 0
def p28s5_3_2 : AnchorState := p28s5_3.child ![28,28,1] 2
def p28s5_5_0 : AnchorState := p28s5_5.child ![28,28,1] 0
def p28s5_5_1 : AnchorState := p28s5_5.child ![28,28,1] 1
def p28s5_7_0 : AnchorState := p28s5_7.child ![28,28,1] 0
end AstraSquares.Exact

import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s30R : List Shape := [(1,1,28),(1,2,24),(1,3,23),(1,4,18),(1,5,17),(1,6,16),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s30 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s30R⟩
def p28s30_0 : AnchorState := p28s30.child ![28,28,1] 0
def p28s30_1 : AnchorState := p28s30.child ![28,28,1] 1
def p28s30_2 : AnchorState := p28s30.child ![28,28,1] 2
def p28s30_3 : AnchorState := p28s30.child ![28,28,1] 3
def p28s30_4 : AnchorState := p28s30.child ![28,28,1] 4
def p28s30_5 : AnchorState := p28s30.child ![28,28,1] 5
def p28s30_6 : AnchorState := p28s30.child ![28,28,1] 6
def p28s30_7 : AnchorState := p28s30.child ![28,28,1] 7
def p28s30_9 : AnchorState := p28s30.child ![28,28,1] 9
def p28s30_11 : AnchorState := p28s30.child ![28,28,1] 11
def p28s30_12 : AnchorState := p28s30.child ![28,28,1] 12
def p28s30_13 : AnchorState := p28s30.child ![28,28,1] 13
def p28s30_14 : AnchorState := p28s30.child ![28,28,1] 14
def p28s30_15 : AnchorState := p28s30.child ![28,28,1] 15
def p28s30_16 : AnchorState := p28s30.child ![28,28,1] 16
def p28s30_17 : AnchorState := p28s30.child ![28,28,1] 17
def p28s30_18 : AnchorState := p28s30.child ![28,28,1] 18
def p28s30_0_1 : AnchorState := p28s30_0.child ![28,28,1] 1
def p28s30_0_3 : AnchorState := p28s30_0.child ![28,28,1] 3
def p28s30_0_5 : AnchorState := p28s30_0.child ![28,28,1] 5
def p28s30_0_7 : AnchorState := p28s30_0.child ![28,28,1] 7
def p28s30_1_1 : AnchorState := p28s30_1.child ![28,28,1] 1
def p28s30_1_3 : AnchorState := p28s30_1.child ![28,28,1] 3
def p28s30_1_5 : AnchorState := p28s30_1.child ![28,28,1] 5
def p28s30_3_0 : AnchorState := p28s30_3.child ![28,28,1] 0
def p28s30_3_2 : AnchorState := p28s30_3.child ![28,28,1] 2
def p28s30_5_0 : AnchorState := p28s30_5.child ![28,28,1] 0
def p28s30_5_2 : AnchorState := p28s30_5.child ![28,28,1] 2
def p28s30_7_0 : AnchorState := p28s30_7.child ![28,28,1] 0
end AstraSquares.Exact

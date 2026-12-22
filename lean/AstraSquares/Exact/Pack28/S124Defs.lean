import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s124R : List Shape := [(1,1,25),(1,2,24),(1,3,21),(1,4,19),(1,5,18),(1,6,16),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s124 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s124R⟩
def p28s124_0 : AnchorState := p28s124.child ![28,28,1] 0
def p28s124_1 : AnchorState := p28s124.child ![28,28,1] 1
def p28s124_2 : AnchorState := p28s124.child ![28,28,1] 2
def p28s124_3 : AnchorState := p28s124.child ![28,28,1] 3
def p28s124_4 : AnchorState := p28s124.child ![28,28,1] 4
def p28s124_5 : AnchorState := p28s124.child ![28,28,1] 5
def p28s124_6 : AnchorState := p28s124.child ![28,28,1] 6
def p28s124_7 : AnchorState := p28s124.child ![28,28,1] 7
def p28s124_8 : AnchorState := p28s124.child ![28,28,1] 8
def p28s124_9 : AnchorState := p28s124.child ![28,28,1] 9
def p28s124_10 : AnchorState := p28s124.child ![28,28,1] 10
def p28s124_11 : AnchorState := p28s124.child ![28,28,1] 11
def p28s124_12 : AnchorState := p28s124.child ![28,28,1] 12
def p28s124_13 : AnchorState := p28s124.child ![28,28,1] 13
def p28s124_14 : AnchorState := p28s124.child ![28,28,1] 14
def p28s124_15 : AnchorState := p28s124.child ![28,28,1] 15
def p28s124_16 : AnchorState := p28s124.child ![28,28,1] 16
def p28s124_17 : AnchorState := p28s124.child ![28,28,1] 17
def p28s124_18 : AnchorState := p28s124.child ![28,28,1] 18
def p28s124_0_1 : AnchorState := p28s124_0.child ![28,28,1] 1
def p28s124_1_1 : AnchorState := p28s124_1.child ![28,28,1] 1
def p28s124_1_3 : AnchorState := p28s124_1.child ![28,28,1] 3
def p28s124_1_5 : AnchorState := p28s124_1.child ![28,28,1] 5
def p28s124_1_9 : AnchorState := p28s124_1.child ![28,28,1] 9
def p28s124_2_2 : AnchorState := p28s124_2.child ![28,28,1] 2
def p28s124_3_1 : AnchorState := p28s124_3.child ![28,28,1] 1
def p28s124_3_3 : AnchorState := p28s124_3.child ![28,28,1] 3
def p28s124_3_5 : AnchorState := p28s124_3.child ![28,28,1] 5
def p28s124_5_0 : AnchorState := p28s124_5.child ![28,28,1] 0
def p28s124_5_1 : AnchorState := p28s124_5.child ![28,28,1] 1
def p28s124_5_3 : AnchorState := p28s124_5.child ![28,28,1] 3
def p28s124_7_0 : AnchorState := p28s124_7.child ![28,28,1] 0
def p28s124_7_1 : AnchorState := p28s124_7.child ![28,28,1] 1
def p28s124_7_2 : AnchorState := p28s124_7.child ![28,28,1] 2
def p28s124_11_0 : AnchorState := p28s124_11.child ![28,28,1] 0
end AstraSquares.Exact

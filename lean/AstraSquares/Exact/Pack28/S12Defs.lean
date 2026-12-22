import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s12R : List Shape := [(1,1,28),(1,2,27),(1,3,18),(1,4,17),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,10,10)]
def p28s12 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s12R⟩
def p28s12_0 : AnchorState := p28s12.child ![28,28,1] 0
def p28s12_1 : AnchorState := p28s12.child ![28,28,1] 1
def p28s12_2 : AnchorState := p28s12.child ![28,28,1] 2
def p28s12_3 : AnchorState := p28s12.child ![28,28,1] 3
def p28s12_5 : AnchorState := p28s12.child ![28,28,1] 5
def p28s12_7 : AnchorState := p28s12.child ![28,28,1] 7
def p28s12_9 : AnchorState := p28s12.child ![28,28,1] 9
def p28s12_10 : AnchorState := p28s12.child ![28,28,1] 10
def p28s12_11 : AnchorState := p28s12.child ![28,28,1] 11
def p28s12_12 : AnchorState := p28s12.child ![28,28,1] 12
def p28s12_13 : AnchorState := p28s12.child ![28,28,1] 13
def p28s12_14 : AnchorState := p28s12.child ![28,28,1] 14
def p28s12_15 : AnchorState := p28s12.child ![28,28,1] 15
def p28s12_16 : AnchorState := p28s12.child ![28,28,1] 16
def p28s12_17 : AnchorState := p28s12.child ![28,28,1] 17
def p28s12_18 : AnchorState := p28s12.child ![28,28,1] 18
def p28s12_0_1 : AnchorState := p28s12_0.child ![28,28,1] 1
def p28s12_0_3 : AnchorState := p28s12_0.child ![28,28,1] 3
def p28s12_0_5 : AnchorState := p28s12_0.child ![28,28,1] 5
def p28s12_0_7 : AnchorState := p28s12_0.child ![28,28,1] 7
def p28s12_0_9 : AnchorState := p28s12_0.child ![28,28,1] 9
def p28s12_1_0 : AnchorState := p28s12_1.child ![28,28,1] 0
def p28s12_1_1 : AnchorState := p28s12_1.child ![28,28,1] 1
def p28s12_1_3 : AnchorState := p28s12_1.child ![28,28,1] 3
def p28s12_1_7 : AnchorState := p28s12_1.child ![28,28,1] 7
def p28s12_2_0 : AnchorState := p28s12_2.child ![28,28,1] 0
def p28s12_3_0 : AnchorState := p28s12_3.child ![28,28,1] 0
def p28s12_3_2 : AnchorState := p28s12_3.child ![28,28,1] 2
def p28s12_5_0 : AnchorState := p28s12_5.child ![28,28,1] 0
def p28s12_5_1 : AnchorState := p28s12_5.child ![28,28,1] 1
def p28s12_9_0 : AnchorState := p28s12_9.child ![28,28,1] 0
end AstraSquares.Exact

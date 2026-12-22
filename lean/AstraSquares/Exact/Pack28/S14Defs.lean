import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s14R : List Shape := [(1,1,28),(1,2,26),(1,3,24),(1,4,19),(1,5,16),(1,6,15),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s14 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s14R⟩
def p28s14_0 : AnchorState := p28s14.child ![28,28,1] 0
def p28s14_1 : AnchorState := p28s14.child ![28,28,1] 1
def p28s14_3 : AnchorState := p28s14.child ![28,28,1] 3
def p28s14_5 : AnchorState := p28s14.child ![28,28,1] 5
def p28s14_7 : AnchorState := p28s14.child ![28,28,1] 7
def p28s14_9 : AnchorState := p28s14.child ![28,28,1] 9
def p28s14_11 : AnchorState := p28s14.child ![28,28,1] 11
def p28s14_12 : AnchorState := p28s14.child ![28,28,1] 12
def p28s14_13 : AnchorState := p28s14.child ![28,28,1] 13
def p28s14_14 : AnchorState := p28s14.child ![28,28,1] 14
def p28s14_15 : AnchorState := p28s14.child ![28,28,1] 15
def p28s14_16 : AnchorState := p28s14.child ![28,28,1] 16
def p28s14_17 : AnchorState := p28s14.child ![28,28,1] 17
def p28s14_18 : AnchorState := p28s14.child ![28,28,1] 18
def p28s14_0_1 : AnchorState := p28s14_0.child ![28,28,1] 1
def p28s14_0_3 : AnchorState := p28s14_0.child ![28,28,1] 3
def p28s14_0_5 : AnchorState := p28s14_0.child ![28,28,1] 5
def p28s14_1_1 : AnchorState := p28s14_1.child ![28,28,1] 1
def p28s14_1_3 : AnchorState := p28s14_1.child ![28,28,1] 3
def p28s14_3_0 : AnchorState := p28s14_3.child ![28,28,1] 0
def p28s14_3_2 : AnchorState := p28s14_3.child ![28,28,1] 2
def p28s14_5_0 : AnchorState := p28s14_5.child ![28,28,1] 0
def p28s14_5_1 : AnchorState := p28s14_5.child ![28,28,1] 1
end AstraSquares.Exact

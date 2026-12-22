import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s29R : List Shape := [(1,1,28),(1,2,24),(1,3,23),(1,4,19),(1,5,16),(1,6,15),(1,7,14),(1,8,12),(1,9,11),(1,10,10)]
def p28s29 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s29R⟩
def p28s29_0 : AnchorState := p28s29.child ![28,28,1] 0
def p28s29_1 : AnchorState := p28s29.child ![28,28,1] 1
def p28s29_2 : AnchorState := p28s29.child ![28,28,1] 2
def p28s29_3 : AnchorState := p28s29.child ![28,28,1] 3
def p28s29_5 : AnchorState := p28s29.child ![28,28,1] 5
def p28s29_6 : AnchorState := p28s29.child ![28,28,1] 6
def p28s29_7 : AnchorState := p28s29.child ![28,28,1] 7
def p28s29_9 : AnchorState := p28s29.child ![28,28,1] 9
def p28s29_11 : AnchorState := p28s29.child ![28,28,1] 11
def p28s29_13 : AnchorState := p28s29.child ![28,28,1] 13
def p28s29_14 : AnchorState := p28s29.child ![28,28,1] 14
def p28s29_15 : AnchorState := p28s29.child ![28,28,1] 15
def p28s29_16 : AnchorState := p28s29.child ![28,28,1] 16
def p28s29_17 : AnchorState := p28s29.child ![28,28,1] 17
def p28s29_18 : AnchorState := p28s29.child ![28,28,1] 18
def p28s29_0_1 : AnchorState := p28s29_0.child ![28,28,1] 1
def p28s29_0_3 : AnchorState := p28s29_0.child ![28,28,1] 3
def p28s29_0_5 : AnchorState := p28s29_0.child ![28,28,1] 5
def p28s29_0_7 : AnchorState := p28s29_0.child ![28,28,1] 7
def p28s29_1_1 : AnchorState := p28s29_1.child ![28,28,1] 1
def p28s29_1_3 : AnchorState := p28s29_1.child ![28,28,1] 3
def p28s29_1_5 : AnchorState := p28s29_1.child ![28,28,1] 5
def p28s29_3_0 : AnchorState := p28s29_3.child ![28,28,1] 0
def p28s29_3_2 : AnchorState := p28s29_3.child ![28,28,1] 2
def p28s29_5_0 : AnchorState := p28s29_5.child ![28,28,1] 0
def p28s29_5_2 : AnchorState := p28s29_5.child ![28,28,1] 2
def p28s29_7_0 : AnchorState := p28s29_7.child ![28,28,1] 0
end AstraSquares.Exact

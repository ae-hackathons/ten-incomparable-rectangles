import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s92R : List Shape := [(1,1,26),(1,2,25),(1,3,23),(1,4,19),(1,5,16),(1,6,15),(1,7,14),(1,8,12),(1,9,11),(1,10,10)]
def p28s92 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s92R⟩
def p28s92_0 : AnchorState := p28s92.child ![28,28,1] 0
def p28s92_1 : AnchorState := p28s92.child ![28,28,1] 1
def p28s92_2 : AnchorState := p28s92.child ![28,28,1] 2
def p28s92_3 : AnchorState := p28s92.child ![28,28,1] 3
def p28s92_5 : AnchorState := p28s92.child ![28,28,1] 5
def p28s92_7 : AnchorState := p28s92.child ![28,28,1] 7
def p28s92_9 : AnchorState := p28s92.child ![28,28,1] 9
def p28s92_11 : AnchorState := p28s92.child ![28,28,1] 11
def p28s92_13 : AnchorState := p28s92.child ![28,28,1] 13
def p28s92_14 : AnchorState := p28s92.child ![28,28,1] 14
def p28s92_15 : AnchorState := p28s92.child ![28,28,1] 15
def p28s92_16 : AnchorState := p28s92.child ![28,28,1] 16
def p28s92_17 : AnchorState := p28s92.child ![28,28,1] 17
def p28s92_18 : AnchorState := p28s92.child ![28,28,1] 18
def p28s92_0_0 : AnchorState := p28s92_0.child ![28,28,1] 0
def p28s92_1_1 : AnchorState := p28s92_1.child ![28,28,1] 1
def p28s92_1_3 : AnchorState := p28s92_1.child ![28,28,1] 3
def p28s92_1_5 : AnchorState := p28s92_1.child ![28,28,1] 5
def p28s92_2_1 : AnchorState := p28s92_2.child ![28,28,1] 1
def p28s92_3_0 : AnchorState := p28s92_3.child ![28,28,1] 0
def p28s92_3_1 : AnchorState := p28s92_3.child ![28,28,1] 1
def p28s92_3_3 : AnchorState := p28s92_3.child ![28,28,1] 3
def p28s92_5_0 : AnchorState := p28s92_5.child ![28,28,1] 0
def p28s92_5_1 : AnchorState := p28s92_5.child ![28,28,1] 1
def p28s92_5_2 : AnchorState := p28s92_5.child ![28,28,1] 2
def p28s92_7_0 : AnchorState := p28s92_7.child ![28,28,1] 0
end AstraSquares.Exact

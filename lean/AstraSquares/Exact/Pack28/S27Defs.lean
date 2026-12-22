import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s27R : List Shape := [(1,1,28),(1,2,25),(1,3,20),(1,4,18),(1,5,17),(1,6,16),(1,7,14),(1,8,12),(1,9,11),(1,10,10)]
def p28s27 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s27R⟩
def p28s27_0 : AnchorState := p28s27.child ![28,28,1] 0
def p28s27_1 : AnchorState := p28s27.child ![28,28,1] 1
def p28s27_3 : AnchorState := p28s27.child ![28,28,1] 3
def p28s27_4 : AnchorState := p28s27.child ![28,28,1] 4
def p28s27_5 : AnchorState := p28s27.child ![28,28,1] 5
def p28s27_7 : AnchorState := p28s27.child ![28,28,1] 7
def p28s27_9 : AnchorState := p28s27.child ![28,28,1] 9
def p28s27_10 : AnchorState := p28s27.child ![28,28,1] 10
def p28s27_11 : AnchorState := p28s27.child ![28,28,1] 11
def p28s27_12 : AnchorState := p28s27.child ![28,28,1] 12
def p28s27_13 : AnchorState := p28s27.child ![28,28,1] 13
def p28s27_14 : AnchorState := p28s27.child ![28,28,1] 14
def p28s27_15 : AnchorState := p28s27.child ![28,28,1] 15
def p28s27_16 : AnchorState := p28s27.child ![28,28,1] 16
def p28s27_17 : AnchorState := p28s27.child ![28,28,1] 17
def p28s27_18 : AnchorState := p28s27.child ![28,28,1] 18
def p28s27_0_1 : AnchorState := p28s27_0.child ![28,28,1] 1
def p28s27_0_3 : AnchorState := p28s27_0.child ![28,28,1] 3
def p28s27_0_5 : AnchorState := p28s27_0.child ![28,28,1] 5
def p28s27_0_7 : AnchorState := p28s27_0.child ![28,28,1] 7
def p28s27_1_1 : AnchorState := p28s27_1.child ![28,28,1] 1
def p28s27_1_3 : AnchorState := p28s27_1.child ![28,28,1] 3
def p28s27_3_0 : AnchorState := p28s27_3.child ![28,28,1] 0
def p28s27_3_2 : AnchorState := p28s27_3.child ![28,28,1] 2
def p28s27_5_0 : AnchorState := p28s27_5.child ![28,28,1] 0
def p28s27_5_2 : AnchorState := p28s27_5.child ![28,28,1] 2
end AstraSquares.Exact

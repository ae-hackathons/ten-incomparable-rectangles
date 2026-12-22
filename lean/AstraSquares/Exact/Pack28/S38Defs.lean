import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s38R : List Shape := [(1,1,28),(1,2,23),(1,3,22),(1,4,19),(1,5,17),(1,6,15),(1,7,14),(1,8,12),(1,9,11),(1,10,10)]
def p28s38 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s38R⟩
def p28s38_0 : AnchorState := p28s38.child ![28,28,1] 0
def p28s38_1 : AnchorState := p28s38.child ![28,28,1] 1
def p28s38_3 : AnchorState := p28s38.child ![28,28,1] 3
def p28s38_5 : AnchorState := p28s38.child ![28,28,1] 5
def p28s38_6 : AnchorState := p28s38.child ![28,28,1] 6
def p28s38_7 : AnchorState := p28s38.child ![28,28,1] 7
def p28s38_8 : AnchorState := p28s38.child ![28,28,1] 8
def p28s38_9 : AnchorState := p28s38.child ![28,28,1] 9
def p28s38_10 : AnchorState := p28s38.child ![28,28,1] 10
def p28s38_11 : AnchorState := p28s38.child ![28,28,1] 11
def p28s38_13 : AnchorState := p28s38.child ![28,28,1] 13
def p28s38_14 : AnchorState := p28s38.child ![28,28,1] 14
def p28s38_15 : AnchorState := p28s38.child ![28,28,1] 15
def p28s38_16 : AnchorState := p28s38.child ![28,28,1] 16
def p28s38_17 : AnchorState := p28s38.child ![28,28,1] 17
def p28s38_18 : AnchorState := p28s38.child ![28,28,1] 18
def p28s38_0_1 : AnchorState := p28s38_0.child ![28,28,1] 1
def p28s38_0_3 : AnchorState := p28s38_0.child ![28,28,1] 3
def p28s38_0_5 : AnchorState := p28s38_0.child ![28,28,1] 5
def p28s38_0_7 : AnchorState := p28s38_0.child ![28,28,1] 7
def p28s38_0_9 : AnchorState := p28s38_0.child ![28,28,1] 9
def p28s38_1_1 : AnchorState := p28s38_1.child ![28,28,1] 1
def p28s38_1_3 : AnchorState := p28s38_1.child ![28,28,1] 3
def p28s38_1_5 : AnchorState := p28s38_1.child ![28,28,1] 5
def p28s38_1_7 : AnchorState := p28s38_1.child ![28,28,1] 7
def p28s38_3_0 : AnchorState := p28s38_3.child ![28,28,1] 0
def p28s38_3_2 : AnchorState := p28s38_3.child ![28,28,1] 2
def p28s38_5_0 : AnchorState := p28s38_5.child ![28,28,1] 0
def p28s38_5_2 : AnchorState := p28s38_5.child ![28,28,1] 2
def p28s38_7_0 : AnchorState := p28s38_7.child ![28,28,1] 0
def p28s38_9_0 : AnchorState := p28s38_9.child ![28,28,1] 0
end AstraSquares.Exact

import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s70R : List Shape := [(1,1,27),(1,2,24),(1,3,23),(1,4,18),(1,5,17),(1,6,15),(1,7,14),(1,8,12),(1,9,11),(1,10,10)]
def p28s70 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s70R⟩
def p28s70_1 : AnchorState := p28s70.child ![28,28,1] 1
def p28s70_2 : AnchorState := p28s70.child ![28,28,1] 2
def p28s70_3 : AnchorState := p28s70.child ![28,28,1] 3
def p28s70_5 : AnchorState := p28s70.child ![28,28,1] 5
def p28s70_6 : AnchorState := p28s70.child ![28,28,1] 6
def p28s70_7 : AnchorState := p28s70.child ![28,28,1] 7
def p28s70_9 : AnchorState := p28s70.child ![28,28,1] 9
def p28s70_11 : AnchorState := p28s70.child ![28,28,1] 11
def p28s70_13 : AnchorState := p28s70.child ![28,28,1] 13
def p28s70_14 : AnchorState := p28s70.child ![28,28,1] 14
def p28s70_15 : AnchorState := p28s70.child ![28,28,1] 15
def p28s70_16 : AnchorState := p28s70.child ![28,28,1] 16
def p28s70_17 : AnchorState := p28s70.child ![28,28,1] 17
def p28s70_18 : AnchorState := p28s70.child ![28,28,1] 18
def p28s70_1_1 : AnchorState := p28s70_1.child ![28,28,1] 1
def p28s70_1_3 : AnchorState := p28s70_1.child ![28,28,1] 3
def p28s70_1_5 : AnchorState := p28s70_1.child ![28,28,1] 5
def p28s70_3_0 : AnchorState := p28s70_3.child ![28,28,1] 0
def p28s70_3_2 : AnchorState := p28s70_3.child ![28,28,1] 2
def p28s70_5_0 : AnchorState := p28s70_5.child ![28,28,1] 0
def p28s70_5_2 : AnchorState := p28s70_5.child ![28,28,1] 2
def p28s70_7_0 : AnchorState := p28s70_7.child ![28,28,1] 0
end AstraSquares.Exact

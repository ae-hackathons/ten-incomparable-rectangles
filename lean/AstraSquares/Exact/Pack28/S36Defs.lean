import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s36R : List Shape := [(1,1,28),(1,2,24),(1,3,20),(1,4,17),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,10,10)]
def p28s36 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s36R⟩
def p28s36_0 : AnchorState := p28s36.child ![28,28,1] 0
def p28s36_1 : AnchorState := p28s36.child ![28,28,1] 1
def p28s36_2 : AnchorState := p28s36.child ![28,28,1] 2
def p28s36_3 : AnchorState := p28s36.child ![28,28,1] 3
def p28s36_4 : AnchorState := p28s36.child ![28,28,1] 4
def p28s36_5 : AnchorState := p28s36.child ![28,28,1] 5
def p28s36_6 : AnchorState := p28s36.child ![28,28,1] 6
def p28s36_7 : AnchorState := p28s36.child ![28,28,1] 7
def p28s36_9 : AnchorState := p28s36.child ![28,28,1] 9
def p28s36_10 : AnchorState := p28s36.child ![28,28,1] 10
def p28s36_11 : AnchorState := p28s36.child ![28,28,1] 11
def p28s36_12 : AnchorState := p28s36.child ![28,28,1] 12
def p28s36_13 : AnchorState := p28s36.child ![28,28,1] 13
def p28s36_14 : AnchorState := p28s36.child ![28,28,1] 14
def p28s36_15 : AnchorState := p28s36.child ![28,28,1] 15
def p28s36_16 : AnchorState := p28s36.child ![28,28,1] 16
def p28s36_17 : AnchorState := p28s36.child ![28,28,1] 17
def p28s36_18 : AnchorState := p28s36.child ![28,28,1] 18
def p28s36_0_1 : AnchorState := p28s36_0.child ![28,28,1] 1
def p28s36_0_3 : AnchorState := p28s36_0.child ![28,28,1] 3
def p28s36_0_5 : AnchorState := p28s36_0.child ![28,28,1] 5
def p28s36_0_7 : AnchorState := p28s36_0.child ![28,28,1] 7
def p28s36_0_9 : AnchorState := p28s36_0.child ![28,28,1] 9
def p28s36_1_1 : AnchorState := p28s36_1.child ![28,28,1] 1
def p28s36_1_3 : AnchorState := p28s36_1.child ![28,28,1] 3
def p28s36_1_7 : AnchorState := p28s36_1.child ![28,28,1] 7
def p28s36_3_0 : AnchorState := p28s36_3.child ![28,28,1] 0
def p28s36_3_2 : AnchorState := p28s36_3.child ![28,28,1] 2
def p28s36_5_0 : AnchorState := p28s36_5.child ![28,28,1] 0
def p28s36_5_2 : AnchorState := p28s36_5.child ![28,28,1] 2
def p28s36_9_0 : AnchorState := p28s36_9.child ![28,28,1] 0
end AstraSquares.Exact

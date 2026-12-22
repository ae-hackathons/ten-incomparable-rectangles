import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s28R : List Shape := [(1,1,28),(1,2,24),(1,3,23),(1,4,21),(1,5,17),(1,6,14),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s28 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s28R⟩
def p28s28_0 : AnchorState := p28s28.child ![28,28,1] 0
def p28s28_1 : AnchorState := p28s28.child ![28,28,1] 1
def p28s28_3 : AnchorState := p28s28.child ![28,28,1] 3
def p28s28_4 : AnchorState := p28s28.child ![28,28,1] 4
def p28s28_5 : AnchorState := p28s28.child ![28,28,1] 5
def p28s28_7 : AnchorState := p28s28.child ![28,28,1] 7
def p28s28_9 : AnchorState := p28s28.child ![28,28,1] 9
def p28s28_11 : AnchorState := p28s28.child ![28,28,1] 11
def p28s28_12 : AnchorState := p28s28.child ![28,28,1] 12
def p28s28_13 : AnchorState := p28s28.child ![28,28,1] 13
def p28s28_14 : AnchorState := p28s28.child ![28,28,1] 14
def p28s28_15 : AnchorState := p28s28.child ![28,28,1] 15
def p28s28_16 : AnchorState := p28s28.child ![28,28,1] 16
def p28s28_17 : AnchorState := p28s28.child ![28,28,1] 17
def p28s28_18 : AnchorState := p28s28.child ![28,28,1] 18
def p28s28_0_1 : AnchorState := p28s28_0.child ![28,28,1] 1
def p28s28_0_3 : AnchorState := p28s28_0.child ![28,28,1] 3
def p28s28_0_5 : AnchorState := p28s28_0.child ![28,28,1] 5
def p28s28_0_7 : AnchorState := p28s28_0.child ![28,28,1] 7
def p28s28_1_1 : AnchorState := p28s28_1.child ![28,28,1] 1
def p28s28_1_3 : AnchorState := p28s28_1.child ![28,28,1] 3
def p28s28_1_5 : AnchorState := p28s28_1.child ![28,28,1] 5
def p28s28_3_0 : AnchorState := p28s28_3.child ![28,28,1] 0
def p28s28_3_2 : AnchorState := p28s28_3.child ![28,28,1] 2
def p28s28_5_0 : AnchorState := p28s28_5.child ![28,28,1] 0
def p28s28_5_2 : AnchorState := p28s28_5.child ![28,28,1] 2
def p28s28_7_0 : AnchorState := p28s28_7.child ![28,28,1] 0
end AstraSquares.Exact

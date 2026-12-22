import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s89R : List Shape := [(1,1,26),(1,2,25),(1,3,24),(1,4,20),(1,5,16),(1,6,15),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s89 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s89R⟩
def p28s89_0 : AnchorState := p28s89.child ![28,28,1] 0
def p28s89_1 : AnchorState := p28s89.child ![28,28,1] 1
def p28s89_2 : AnchorState := p28s89.child ![28,28,1] 2
def p28s89_3 : AnchorState := p28s89.child ![28,28,1] 3
def p28s89_5 : AnchorState := p28s89.child ![28,28,1] 5
def p28s89_7 : AnchorState := p28s89.child ![28,28,1] 7
def p28s89_9 : AnchorState := p28s89.child ![28,28,1] 9
def p28s89_11 : AnchorState := p28s89.child ![28,28,1] 11
def p28s89_12 : AnchorState := p28s89.child ![28,28,1] 12
def p28s89_13 : AnchorState := p28s89.child ![28,28,1] 13
def p28s89_14 : AnchorState := p28s89.child ![28,28,1] 14
def p28s89_15 : AnchorState := p28s89.child ![28,28,1] 15
def p28s89_16 : AnchorState := p28s89.child ![28,28,1] 16
def p28s89_17 : AnchorState := p28s89.child ![28,28,1] 17
def p28s89_18 : AnchorState := p28s89.child ![28,28,1] 18
def p28s89_0_0 : AnchorState := p28s89_0.child ![28,28,1] 0
def p28s89_1_1 : AnchorState := p28s89_1.child ![28,28,1] 1
def p28s89_1_3 : AnchorState := p28s89_1.child ![28,28,1] 3
def p28s89_2_1 : AnchorState := p28s89_2.child ![28,28,1] 1
def p28s89_3_0 : AnchorState := p28s89_3.child ![28,28,1] 0
def p28s89_3_1 : AnchorState := p28s89_3.child ![28,28,1] 1
def p28s89_3_3 : AnchorState := p28s89_3.child ![28,28,1] 3
def p28s89_5_0 : AnchorState := p28s89_5.child ![28,28,1] 0
def p28s89_5_1 : AnchorState := p28s89_5.child ![28,28,1] 1
def p28s89_5_2 : AnchorState := p28s89_5.child ![28,28,1] 2
end AstraSquares.Exact

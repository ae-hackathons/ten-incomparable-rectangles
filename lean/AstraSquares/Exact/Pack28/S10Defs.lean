import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s10R : List Shape := [(1,1,28),(1,2,27),(1,3,21),(1,4,17),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,11),(1,10,10)]
def p28s10 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s10R⟩
def p28s10_0 : AnchorState := p28s10.child ![28,28,1] 0
def p28s10_1 : AnchorState := p28s10.child ![28,28,1] 1
def p28s10_2 : AnchorState := p28s10.child ![28,28,1] 2
def p28s10_3 : AnchorState := p28s10.child ![28,28,1] 3
def p28s10_5 : AnchorState := p28s10.child ![28,28,1] 5
def p28s10_7 : AnchorState := p28s10.child ![28,28,1] 7
def p28s10_9 : AnchorState := p28s10.child ![28,28,1] 9
def p28s10_10 : AnchorState := p28s10.child ![28,28,1] 10
def p28s10_11 : AnchorState := p28s10.child ![28,28,1] 11
def p28s10_12 : AnchorState := p28s10.child ![28,28,1] 12
def p28s10_13 : AnchorState := p28s10.child ![28,28,1] 13
def p28s10_14 : AnchorState := p28s10.child ![28,28,1] 14
def p28s10_15 : AnchorState := p28s10.child ![28,28,1] 15
def p28s10_16 : AnchorState := p28s10.child ![28,28,1] 16
def p28s10_17 : AnchorState := p28s10.child ![28,28,1] 17
def p28s10_18 : AnchorState := p28s10.child ![28,28,1] 18
def p28s10_0_1 : AnchorState := p28s10_0.child ![28,28,1] 1
def p28s10_0_3 : AnchorState := p28s10_0.child ![28,28,1] 3
def p28s10_0_5 : AnchorState := p28s10_0.child ![28,28,1] 5
def p28s10_0_7 : AnchorState := p28s10_0.child ![28,28,1] 7
def p28s10_1_0 : AnchorState := p28s10_1.child ![28,28,1] 0
def p28s10_1_1 : AnchorState := p28s10_1.child ![28,28,1] 1
def p28s10_1_3 : AnchorState := p28s10_1.child ![28,28,1] 3
def p28s10_2_0 : AnchorState := p28s10_2.child ![28,28,1] 0
def p28s10_3_0 : AnchorState := p28s10_3.child ![28,28,1] 0
def p28s10_3_2 : AnchorState := p28s10_3.child ![28,28,1] 2
def p28s10_5_0 : AnchorState := p28s10_5.child ![28,28,1] 0
def p28s10_5_1 : AnchorState := p28s10_5.child ![28,28,1] 1
end AstraSquares.Exact

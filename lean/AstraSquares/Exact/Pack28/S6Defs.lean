import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s6R : List Shape := [(1,1,28),(1,2,27),(1,3,22),(1,4,20),(1,5,16),(1,6,15),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s6 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s6R⟩
def p28s6_0 : AnchorState := p28s6.child ![28,28,1] 0
def p28s6_1 : AnchorState := p28s6.child ![28,28,1] 1
def p28s6_2 : AnchorState := p28s6.child ![28,28,1] 2
def p28s6_3 : AnchorState := p28s6.child ![28,28,1] 3
def p28s6_5 : AnchorState := p28s6.child ![28,28,1] 5
def p28s6_7 : AnchorState := p28s6.child ![28,28,1] 7
def p28s6_9 : AnchorState := p28s6.child ![28,28,1] 9
def p28s6_10 : AnchorState := p28s6.child ![28,28,1] 10
def p28s6_11 : AnchorState := p28s6.child ![28,28,1] 11
def p28s6_12 : AnchorState := p28s6.child ![28,28,1] 12
def p28s6_13 : AnchorState := p28s6.child ![28,28,1] 13
def p28s6_14 : AnchorState := p28s6.child ![28,28,1] 14
def p28s6_15 : AnchorState := p28s6.child ![28,28,1] 15
def p28s6_16 : AnchorState := p28s6.child ![28,28,1] 16
def p28s6_17 : AnchorState := p28s6.child ![28,28,1] 17
def p28s6_18 : AnchorState := p28s6.child ![28,28,1] 18
def p28s6_0_1 : AnchorState := p28s6_0.child ![28,28,1] 1
def p28s6_0_3 : AnchorState := p28s6_0.child ![28,28,1] 3
def p28s6_0_5 : AnchorState := p28s6_0.child ![28,28,1] 5
def p28s6_0_9 : AnchorState := p28s6_0.child ![28,28,1] 9
def p28s6_1_0 : AnchorState := p28s6_1.child ![28,28,1] 0
def p28s6_1_1 : AnchorState := p28s6_1.child ![28,28,1] 1
def p28s6_1_3 : AnchorState := p28s6_1.child ![28,28,1] 3
def p28s6_2_0 : AnchorState := p28s6_2.child ![28,28,1] 0
def p28s6_3_0 : AnchorState := p28s6_3.child ![28,28,1] 0
def p28s6_3_2 : AnchorState := p28s6_3.child ![28,28,1] 2
def p28s6_5_0 : AnchorState := p28s6_5.child ![28,28,1] 0
def p28s6_5_1 : AnchorState := p28s6_5.child ![28,28,1] 1
end AstraSquares.Exact

import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s1R : List Shape := [(1,1,28),(1,2,27),(1,3,26),(1,4,17),(1,5,16),(1,6,15),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s1 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s1R⟩
def p28s1_0 : AnchorState := p28s1.child ![28,28,1] 0
def p28s1_1 : AnchorState := p28s1.child ![28,28,1] 1
def p28s1_2 : AnchorState := p28s1.child ![28,28,1] 2
def p28s1_3 : AnchorState := p28s1.child ![28,28,1] 3
def p28s1_5 : AnchorState := p28s1.child ![28,28,1] 5
def p28s1_7 : AnchorState := p28s1.child ![28,28,1] 7
def p28s1_9 : AnchorState := p28s1.child ![28,28,1] 9
def p28s1_11 : AnchorState := p28s1.child ![28,28,1] 11
def p28s1_12 : AnchorState := p28s1.child ![28,28,1] 12
def p28s1_13 : AnchorState := p28s1.child ![28,28,1] 13
def p28s1_14 : AnchorState := p28s1.child ![28,28,1] 14
def p28s1_15 : AnchorState := p28s1.child ![28,28,1] 15
def p28s1_16 : AnchorState := p28s1.child ![28,28,1] 16
def p28s1_17 : AnchorState := p28s1.child ![28,28,1] 17
def p28s1_18 : AnchorState := p28s1.child ![28,28,1] 18
def p28s1_0_1 : AnchorState := p28s1_0.child ![28,28,1] 1
def p28s1_0_3 : AnchorState := p28s1_0.child ![28,28,1] 3
def p28s1_0_5 : AnchorState := p28s1_0.child ![28,28,1] 5
def p28s1_0_7 : AnchorState := p28s1_0.child ![28,28,1] 7
def p28s1_0_9 : AnchorState := p28s1_0.child ![28,28,1] 9
def p28s1_1_0 : AnchorState := p28s1_1.child ![28,28,1] 0
def p28s1_1_1 : AnchorState := p28s1_1.child ![28,28,1] 1
def p28s1_1_3 : AnchorState := p28s1_1.child ![28,28,1] 3
def p28s1_2_0 : AnchorState := p28s1_2.child ![28,28,1] 0
def p28s1_3_0 : AnchorState := p28s1_3.child ![28,28,1] 0
def p28s1_3_2 : AnchorState := p28s1_3.child ![28,28,1] 2
def p28s1_5_0 : AnchorState := p28s1_5.child ![28,28,1] 0
def p28s1_5_1 : AnchorState := p28s1_5.child ![28,28,1] 1
end AstraSquares.Exact

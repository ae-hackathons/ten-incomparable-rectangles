import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s97R : List Shape := [(1,1,26),(1,2,25),(1,3,20),(1,4,19),(1,5,18),(1,6,16),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s97 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s97R⟩
def p28s97_0 : AnchorState := p28s97.child ![28,28,1] 0
def p28s97_1 : AnchorState := p28s97.child ![28,28,1] 1
def p28s97_2 : AnchorState := p28s97.child ![28,28,1] 2
def p28s97_3 : AnchorState := p28s97.child ![28,28,1] 3
def p28s97_5 : AnchorState := p28s97.child ![28,28,1] 5
def p28s97_7 : AnchorState := p28s97.child ![28,28,1] 7
def p28s97_8 : AnchorState := p28s97.child ![28,28,1] 8
def p28s97_9 : AnchorState := p28s97.child ![28,28,1] 9
def p28s97_10 : AnchorState := p28s97.child ![28,28,1] 10
def p28s97_11 : AnchorState := p28s97.child ![28,28,1] 11
def p28s97_12 : AnchorState := p28s97.child ![28,28,1] 12
def p28s97_13 : AnchorState := p28s97.child ![28,28,1] 13
def p28s97_14 : AnchorState := p28s97.child ![28,28,1] 14
def p28s97_15 : AnchorState := p28s97.child ![28,28,1] 15
def p28s97_16 : AnchorState := p28s97.child ![28,28,1] 16
def p28s97_17 : AnchorState := p28s97.child ![28,28,1] 17
def p28s97_18 : AnchorState := p28s97.child ![28,28,1] 18
def p28s97_0_0 : AnchorState := p28s97_0.child ![28,28,1] 0
def p28s97_1_1 : AnchorState := p28s97_1.child ![28,28,1] 1
def p28s97_1_3 : AnchorState := p28s97_1.child ![28,28,1] 3
def p28s97_1_5 : AnchorState := p28s97_1.child ![28,28,1] 5
def p28s97_2_1 : AnchorState := p28s97_2.child ![28,28,1] 1
def p28s97_3_0 : AnchorState := p28s97_3.child ![28,28,1] 0
def p28s97_3_1 : AnchorState := p28s97_3.child ![28,28,1] 1
def p28s97_3_3 : AnchorState := p28s97_3.child ![28,28,1] 3
def p28s97_3_5 : AnchorState := p28s97_3.child ![28,28,1] 5
def p28s97_5_0 : AnchorState := p28s97_5.child ![28,28,1] 0
def p28s97_5_1 : AnchorState := p28s97_5.child ![28,28,1] 1
def p28s97_5_2 : AnchorState := p28s97_5.child ![28,28,1] 2
def p28s97_7_0 : AnchorState := p28s97_7.child ![28,28,1] 0
def p28s97_7_1 : AnchorState := p28s97_7.child ![28,28,1] 1
end AstraSquares.Exact

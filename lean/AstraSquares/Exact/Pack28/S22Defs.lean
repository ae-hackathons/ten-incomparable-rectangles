import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s22R : List Shape := [(1,1,28),(1,2,25),(1,3,22),(1,4,20),(1,5,18),(1,6,14),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s22 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s22R⟩
def p28s22_0 : AnchorState := p28s22.child ![28,28,1] 0
def p28s22_1 : AnchorState := p28s22.child ![28,28,1] 1
def p28s22_3 : AnchorState := p28s22.child ![28,28,1] 3
def p28s22_5 : AnchorState := p28s22.child ![28,28,1] 5
def p28s22_7 : AnchorState := p28s22.child ![28,28,1] 7
def p28s22_8 : AnchorState := p28s22.child ![28,28,1] 8
def p28s22_9 : AnchorState := p28s22.child ![28,28,1] 9
def p28s22_10 : AnchorState := p28s22.child ![28,28,1] 10
def p28s22_11 : AnchorState := p28s22.child ![28,28,1] 11
def p28s22_12 : AnchorState := p28s22.child ![28,28,1] 12
def p28s22_13 : AnchorState := p28s22.child ![28,28,1] 13
def p28s22_14 : AnchorState := p28s22.child ![28,28,1] 14
def p28s22_15 : AnchorState := p28s22.child ![28,28,1] 15
def p28s22_16 : AnchorState := p28s22.child ![28,28,1] 16
def p28s22_17 : AnchorState := p28s22.child ![28,28,1] 17
def p28s22_18 : AnchorState := p28s22.child ![28,28,1] 18
def p28s22_0_1 : AnchorState := p28s22_0.child ![28,28,1] 1
def p28s22_0_3 : AnchorState := p28s22_0.child ![28,28,1] 3
def p28s22_0_5 : AnchorState := p28s22_0.child ![28,28,1] 5
def p28s22_0_7 : AnchorState := p28s22_0.child ![28,28,1] 7
def p28s22_0_9 : AnchorState := p28s22_0.child ![28,28,1] 9
def p28s22_1_1 : AnchorState := p28s22_1.child ![28,28,1] 1
def p28s22_1_3 : AnchorState := p28s22_1.child ![28,28,1] 3
def p28s22_1_7 : AnchorState := p28s22_1.child ![28,28,1] 7
def p28s22_3_0 : AnchorState := p28s22_3.child ![28,28,1] 0
def p28s22_3_2 : AnchorState := p28s22_3.child ![28,28,1] 2
def p28s22_3_4 : AnchorState := p28s22_3.child ![28,28,1] 4
def p28s22_5_0 : AnchorState := p28s22_5.child ![28,28,1] 0
def p28s22_5_2 : AnchorState := p28s22_5.child ![28,28,1] 2
def p28s22_7_1 : AnchorState := p28s22_7.child ![28,28,1] 1
def p28s22_9_0 : AnchorState := p28s22_9.child ![28,28,1] 0
end AstraSquares.Exact

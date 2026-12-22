import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s49R : List Shape := [(1,1,28),(1,2,21),(1,3,19),(1,4,18),(1,5,17),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,10,10)]
def p28s49 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s49R⟩
def p28s49_0 : AnchorState := p28s49.child ![28,28,1] 0
def p28s49_1 : AnchorState := p28s49.child ![28,28,1] 1
def p28s49_3 : AnchorState := p28s49.child ![28,28,1] 3
def p28s49_4 : AnchorState := p28s49.child ![28,28,1] 4
def p28s49_5 : AnchorState := p28s49.child ![28,28,1] 5
def p28s49_6 : AnchorState := p28s49.child ![28,28,1] 6
def p28s49_7 : AnchorState := p28s49.child ![28,28,1] 7
def p28s49_8 : AnchorState := p28s49.child ![28,28,1] 8
def p28s49_9 : AnchorState := p28s49.child ![28,28,1] 9
def p28s49_10 : AnchorState := p28s49.child ![28,28,1] 10
def p28s49_11 : AnchorState := p28s49.child ![28,28,1] 11
def p28s49_12 : AnchorState := p28s49.child ![28,28,1] 12
def p28s49_13 : AnchorState := p28s49.child ![28,28,1] 13
def p28s49_14 : AnchorState := p28s49.child ![28,28,1] 14
def p28s49_15 : AnchorState := p28s49.child ![28,28,1] 15
def p28s49_16 : AnchorState := p28s49.child ![28,28,1] 16
def p28s49_17 : AnchorState := p28s49.child ![28,28,1] 17
def p28s49_18 : AnchorState := p28s49.child ![28,28,1] 18
def p28s49_0_1 : AnchorState := p28s49_0.child ![28,28,1] 1
def p28s49_0_3 : AnchorState := p28s49_0.child ![28,28,1] 3
def p28s49_0_5 : AnchorState := p28s49_0.child ![28,28,1] 5
def p28s49_0_7 : AnchorState := p28s49_0.child ![28,28,1] 7
def p28s49_0_11 : AnchorState := p28s49_0.child ![28,28,1] 11
def p28s49_1_1 : AnchorState := p28s49_1.child ![28,28,1] 1
def p28s49_1_3 : AnchorState := p28s49_1.child ![28,28,1] 3
def p28s49_1_5 : AnchorState := p28s49_1.child ![28,28,1] 5
def p28s49_1_7 : AnchorState := p28s49_1.child ![28,28,1] 7
def p28s49_1_9 : AnchorState := p28s49_1.child ![28,28,1] 9
def p28s49_3_0 : AnchorState := p28s49_3.child ![28,28,1] 0
def p28s49_3_2 : AnchorState := p28s49_3.child ![28,28,1] 2
def p28s49_5_0 : AnchorState := p28s49_5.child ![28,28,1] 0
def p28s49_5_2 : AnchorState := p28s49_5.child ![28,28,1] 2
def p28s49_7_0 : AnchorState := p28s49_7.child ![28,28,1] 0
def p28s49_9_0 : AnchorState := p28s49_9.child ![28,28,1] 0
def p28s49_11_0 : AnchorState := p28s49_11.child ![28,28,1] 0
end AstraSquares.Exact

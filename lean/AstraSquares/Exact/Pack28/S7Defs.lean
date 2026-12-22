import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s7R : List Shape := [(1,1,28),(1,2,27),(1,3,22),(1,4,19),(1,5,18),(1,6,14),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s7 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s7R⟩
def p28s7_0 : AnchorState := p28s7.child ![28,28,1] 0
def p28s7_1 : AnchorState := p28s7.child ![28,28,1] 1
def p28s7_2 : AnchorState := p28s7.child ![28,28,1] 2
def p28s7_3 : AnchorState := p28s7.child ![28,28,1] 3
def p28s7_5 : AnchorState := p28s7.child ![28,28,1] 5
def p28s7_7 : AnchorState := p28s7.child ![28,28,1] 7
def p28s7_8 : AnchorState := p28s7.child ![28,28,1] 8
def p28s7_9 : AnchorState := p28s7.child ![28,28,1] 9
def p28s7_10 : AnchorState := p28s7.child ![28,28,1] 10
def p28s7_11 : AnchorState := p28s7.child ![28,28,1] 11
def p28s7_12 : AnchorState := p28s7.child ![28,28,1] 12
def p28s7_13 : AnchorState := p28s7.child ![28,28,1] 13
def p28s7_14 : AnchorState := p28s7.child ![28,28,1] 14
def p28s7_15 : AnchorState := p28s7.child ![28,28,1] 15
def p28s7_16 : AnchorState := p28s7.child ![28,28,1] 16
def p28s7_17 : AnchorState := p28s7.child ![28,28,1] 17
def p28s7_18 : AnchorState := p28s7.child ![28,28,1] 18
def p28s7_0_1 : AnchorState := p28s7_0.child ![28,28,1] 1
def p28s7_0_3 : AnchorState := p28s7_0.child ![28,28,1] 3
def p28s7_0_5 : AnchorState := p28s7_0.child ![28,28,1] 5
def p28s7_0_7 : AnchorState := p28s7_0.child ![28,28,1] 7
def p28s7_1_0 : AnchorState := p28s7_1.child ![28,28,1] 0
def p28s7_1_1 : AnchorState := p28s7_1.child ![28,28,1] 1
def p28s7_1_3 : AnchorState := p28s7_1.child ![28,28,1] 3
def p28s7_2_0 : AnchorState := p28s7_2.child ![28,28,1] 0
def p28s7_3_0 : AnchorState := p28s7_3.child ![28,28,1] 0
def p28s7_3_2 : AnchorState := p28s7_3.child ![28,28,1] 2
def p28s7_3_4 : AnchorState := p28s7_3.child ![28,28,1] 4
def p28s7_5_0 : AnchorState := p28s7_5.child ![28,28,1] 0
def p28s7_5_1 : AnchorState := p28s7_5.child ![28,28,1] 1
def p28s7_7_1 : AnchorState := p28s7_7.child ![28,28,1] 1
end AstraSquares.Exact

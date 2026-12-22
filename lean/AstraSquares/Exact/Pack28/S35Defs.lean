import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s35R : List Shape := [(1,1,28),(1,2,24),(1,3,20),(1,4,18),(1,5,17),(1,6,15),(1,7,14),(1,8,13),(1,9,11),(1,10,10)]
def p28s35 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s35R⟩
def p28s35_0 : AnchorState := p28s35.child ![28,28,1] 0
def p28s35_1 : AnchorState := p28s35.child ![28,28,1] 1
def p28s35_2 : AnchorState := p28s35.child ![28,28,1] 2
def p28s35_3 : AnchorState := p28s35.child ![28,28,1] 3
def p28s35_4 : AnchorState := p28s35.child ![28,28,1] 4
def p28s35_5 : AnchorState := p28s35.child ![28,28,1] 5
def p28s35_6 : AnchorState := p28s35.child ![28,28,1] 6
def p28s35_7 : AnchorState := p28s35.child ![28,28,1] 7
def p28s35_9 : AnchorState := p28s35.child ![28,28,1] 9
def p28s35_10 : AnchorState := p28s35.child ![28,28,1] 10
def p28s35_11 : AnchorState := p28s35.child ![28,28,1] 11
def p28s35_12 : AnchorState := p28s35.child ![28,28,1] 12
def p28s35_13 : AnchorState := p28s35.child ![28,28,1] 13
def p28s35_14 : AnchorState := p28s35.child ![28,28,1] 14
def p28s35_15 : AnchorState := p28s35.child ![28,28,1] 15
def p28s35_16 : AnchorState := p28s35.child ![28,28,1] 16
def p28s35_17 : AnchorState := p28s35.child ![28,28,1] 17
def p28s35_18 : AnchorState := p28s35.child ![28,28,1] 18
def p28s35_0_1 : AnchorState := p28s35_0.child ![28,28,1] 1
def p28s35_0_3 : AnchorState := p28s35_0.child ![28,28,1] 3
def p28s35_0_5 : AnchorState := p28s35_0.child ![28,28,1] 5
def p28s35_0_7 : AnchorState := p28s35_0.child ![28,28,1] 7
def p28s35_0_13 : AnchorState := p28s35_0.child ![28,28,1] 13
def p28s35_1_1 : AnchorState := p28s35_1.child ![28,28,1] 1
def p28s35_1_3 : AnchorState := p28s35_1.child ![28,28,1] 3
def p28s35_1_7 : AnchorState := p28s35_1.child ![28,28,1] 7
def p28s35_3_0 : AnchorState := p28s35_3.child ![28,28,1] 0
def p28s35_3_2 : AnchorState := p28s35_3.child ![28,28,1] 2
def p28s35_5_0 : AnchorState := p28s35_5.child ![28,28,1] 0
def p28s35_5_2 : AnchorState := p28s35_5.child ![28,28,1] 2
def p28s35_9_0 : AnchorState := p28s35_9.child ![28,28,1] 0
end AstraSquares.Exact

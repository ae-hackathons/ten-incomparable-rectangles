import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s15R : List Shape := [(1,1,28),(1,2,26),(1,3,23),(1,4,20),(1,5,17),(1,6,14),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s15 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s15R⟩
def p28s15_0 : AnchorState := p28s15.child ![28,28,1] 0
def p28s15_1 : AnchorState := p28s15.child ![28,28,1] 1
def p28s15_3 : AnchorState := p28s15.child ![28,28,1] 3
def p28s15_5 : AnchorState := p28s15.child ![28,28,1] 5
def p28s15_7 : AnchorState := p28s15.child ![28,28,1] 7
def p28s15_9 : AnchorState := p28s15.child ![28,28,1] 9
def p28s15_11 : AnchorState := p28s15.child ![28,28,1] 11
def p28s15_12 : AnchorState := p28s15.child ![28,28,1] 12
def p28s15_13 : AnchorState := p28s15.child ![28,28,1] 13
def p28s15_14 : AnchorState := p28s15.child ![28,28,1] 14
def p28s15_15 : AnchorState := p28s15.child ![28,28,1] 15
def p28s15_16 : AnchorState := p28s15.child ![28,28,1] 16
def p28s15_17 : AnchorState := p28s15.child ![28,28,1] 17
def p28s15_18 : AnchorState := p28s15.child ![28,28,1] 18
def p28s15_0_1 : AnchorState := p28s15_0.child ![28,28,1] 1
def p28s15_0_3 : AnchorState := p28s15_0.child ![28,28,1] 3
def p28s15_0_5 : AnchorState := p28s15_0.child ![28,28,1] 5
def p28s15_0_7 : AnchorState := p28s15_0.child ![28,28,1] 7
def p28s15_0_9 : AnchorState := p28s15_0.child ![28,28,1] 9
def p28s15_1_1 : AnchorState := p28s15_1.child ![28,28,1] 1
def p28s15_1_3 : AnchorState := p28s15_1.child ![28,28,1] 3
def p28s15_1_5 : AnchorState := p28s15_1.child ![28,28,1] 5
def p28s15_3_0 : AnchorState := p28s15_3.child ![28,28,1] 0
def p28s15_3_2 : AnchorState := p28s15_3.child ![28,28,1] 2
def p28s15_5_0 : AnchorState := p28s15_5.child ![28,28,1] 0
def p28s15_5_1 : AnchorState := p28s15_5.child ![28,28,1] 1
def p28s15_7_0 : AnchorState := p28s15_7.child ![28,28,1] 0
end AstraSquares.Exact

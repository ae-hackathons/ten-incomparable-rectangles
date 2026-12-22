import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s167R : List Shape := [(1,1,21),(1,2,20),(1,3,18),(1,4,17),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,11,11)]
def p28s167 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s167R⟩
def p28s167_0 : AnchorState := p28s167.child ![28,28,1] 0
def p28s167_1 : AnchorState := p28s167.child ![28,28,1] 1
def p28s167_2 : AnchorState := p28s167.child ![28,28,1] 2
def p28s167_3 : AnchorState := p28s167.child ![28,28,1] 3
def p28s167_4 : AnchorState := p28s167.child ![28,28,1] 4
def p28s167_5 : AnchorState := p28s167.child ![28,28,1] 5
def p28s167_6 : AnchorState := p28s167.child ![28,28,1] 6
def p28s167_7 : AnchorState := p28s167.child ![28,28,1] 7
def p28s167_8 : AnchorState := p28s167.child ![28,28,1] 8
def p28s167_9 : AnchorState := p28s167.child ![28,28,1] 9
def p28s167_10 : AnchorState := p28s167.child ![28,28,1] 10
def p28s167_11 : AnchorState := p28s167.child ![28,28,1] 11
def p28s167_12 : AnchorState := p28s167.child ![28,28,1] 12
def p28s167_13 : AnchorState := p28s167.child ![28,28,1] 13
def p28s167_14 : AnchorState := p28s167.child ![28,28,1] 14
def p28s167_15 : AnchorState := p28s167.child ![28,28,1] 15
def p28s167_16 : AnchorState := p28s167.child ![28,28,1] 16
def p28s167_17 : AnchorState := p28s167.child ![28,28,1] 17
def p28s167_18 : AnchorState := p28s167.child ![28,28,1] 18
def p28s167_1_1 : AnchorState := p28s167_1.child ![28,28,1] 1
def p28s167_1_3 : AnchorState := p28s167_1.child ![28,28,1] 3
def p28s167_1_5 : AnchorState := p28s167_1.child ![28,28,1] 5
def p28s167_1_7 : AnchorState := p28s167_1.child ![28,28,1] 7
def p28s167_1_11 : AnchorState := p28s167_1.child ![28,28,1] 11
def p28s167_2_6 : AnchorState := p28s167_2.child ![28,28,1] 6
def p28s167_3_1 : AnchorState := p28s167_3.child ![28,28,1] 1
def p28s167_3_3 : AnchorState := p28s167_3.child ![28,28,1] 3
def p28s167_5_1 : AnchorState := p28s167_5.child ![28,28,1] 1
def p28s167_5_3 : AnchorState := p28s167_5.child ![28,28,1] 3
def p28s167_5_5 : AnchorState := p28s167_5.child ![28,28,1] 5
def p28s167_5_7 : AnchorState := p28s167_5.child ![28,28,1] 7
def p28s167_7_1 : AnchorState := p28s167_7.child ![28,28,1] 1
def p28s167_7_5 : AnchorState := p28s167_7.child ![28,28,1] 5
def p28s167_9_1 : AnchorState := p28s167_9.child ![28,28,1] 1
def p28s167_9_5 : AnchorState := p28s167_9.child ![28,28,1] 5
def p28s167_13_1 : AnchorState := p28s167_13.child ![28,28,1] 1
def p28s167_15_1 : AnchorState := p28s167_15.child ![28,28,1] 1
end AstraSquares.Exact

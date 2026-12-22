import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s141R : List Shape := [(1,1,25),(1,2,20),(1,3,19),(1,4,18),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,10,11)]
def p28s141 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s141R⟩
def p28s141_0 : AnchorState := p28s141.child ![28,28,1] 0
def p28s141_1 : AnchorState := p28s141.child ![28,28,1] 1
def p28s141_2 : AnchorState := p28s141.child ![28,28,1] 2
def p28s141_3 : AnchorState := p28s141.child ![28,28,1] 3
def p28s141_4 : AnchorState := p28s141.child ![28,28,1] 4
def p28s141_5 : AnchorState := p28s141.child ![28,28,1] 5
def p28s141_6 : AnchorState := p28s141.child ![28,28,1] 6
def p28s141_7 : AnchorState := p28s141.child ![28,28,1] 7
def p28s141_8 : AnchorState := p28s141.child ![28,28,1] 8
def p28s141_9 : AnchorState := p28s141.child ![28,28,1] 9
def p28s141_10 : AnchorState := p28s141.child ![28,28,1] 10
def p28s141_11 : AnchorState := p28s141.child ![28,28,1] 11
def p28s141_12 : AnchorState := p28s141.child ![28,28,1] 12
def p28s141_13 : AnchorState := p28s141.child ![28,28,1] 13
def p28s141_14 : AnchorState := p28s141.child ![28,28,1] 14
def p28s141_15 : AnchorState := p28s141.child ![28,28,1] 15
def p28s141_16 : AnchorState := p28s141.child ![28,28,1] 16
def p28s141_17 : AnchorState := p28s141.child ![28,28,1] 17
def p28s141_18 : AnchorState := p28s141.child ![28,28,1] 18
def p28s141_19 : AnchorState := p28s141.child ![28,28,1] 19
def p28s141_0_1 : AnchorState := p28s141_0.child ![28,28,1] 1
def p28s141_1_1 : AnchorState := p28s141_1.child ![28,28,1] 1
def p28s141_1_3 : AnchorState := p28s141_1.child ![28,28,1] 3
def p28s141_1_5 : AnchorState := p28s141_1.child ![28,28,1] 5
def p28s141_1_7 : AnchorState := p28s141_1.child ![28,28,1] 7
def p28s141_1_9 : AnchorState := p28s141_1.child ![28,28,1] 9
def p28s141_1_11 : AnchorState := p28s141_1.child ![28,28,1] 11
def p28s141_2_6 : AnchorState := p28s141_2.child ![28,28,1] 6
def p28s141_3_1 : AnchorState := p28s141_3.child ![28,28,1] 1
def p28s141_3_3 : AnchorState := p28s141_3.child ![28,28,1] 3
def p28s141_5_0 : AnchorState := p28s141_5.child ![28,28,1] 0
def p28s141_5_1 : AnchorState := p28s141_5.child ![28,28,1] 1
def p28s141_5_3 : AnchorState := p28s141_5.child ![28,28,1] 3
def p28s141_5_5 : AnchorState := p28s141_5.child ![28,28,1] 5
def p28s141_5_7 : AnchorState := p28s141_5.child ![28,28,1] 7
def p28s141_7_0 : AnchorState := p28s141_7.child ![28,28,1] 0
def p28s141_7_4 : AnchorState := p28s141_7.child ![28,28,1] 4
def p28s141_9_0 : AnchorState := p28s141_9.child ![28,28,1] 0
def p28s141_9_4 : AnchorState := p28s141_9.child ![28,28,1] 4
def p28s141_11_0 : AnchorState := p28s141_11.child ![28,28,1] 0
def p28s141_13_0 : AnchorState := p28s141_13.child ![28,28,1] 0
def p28s141_15_1 : AnchorState := p28s141_15.child ![28,28,1] 1
end AstraSquares.Exact

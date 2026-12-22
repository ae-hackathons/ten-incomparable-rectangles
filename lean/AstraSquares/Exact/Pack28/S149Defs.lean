import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s149R : List Shape := [(1,1,24),(1,2,23),(1,3,20),(1,4,18),(1,5,17),(1,6,16),(1,7,14),(1,8,13),(1,9,11),(1,10,10)]
def p28s149 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s149R⟩
def p28s149_0 : AnchorState := p28s149.child ![28,28,1] 0
def p28s149_1 : AnchorState := p28s149.child ![28,28,1] 1
def p28s149_2 : AnchorState := p28s149.child ![28,28,1] 2
def p28s149_3 : AnchorState := p28s149.child ![28,28,1] 3
def p28s149_4 : AnchorState := p28s149.child ![28,28,1] 4
def p28s149_5 : AnchorState := p28s149.child ![28,28,1] 5
def p28s149_6 : AnchorState := p28s149.child ![28,28,1] 6
def p28s149_7 : AnchorState := p28s149.child ![28,28,1] 7
def p28s149_8 : AnchorState := p28s149.child ![28,28,1] 8
def p28s149_9 : AnchorState := p28s149.child ![28,28,1] 9
def p28s149_10 : AnchorState := p28s149.child ![28,28,1] 10
def p28s149_11 : AnchorState := p28s149.child ![28,28,1] 11
def p28s149_12 : AnchorState := p28s149.child ![28,28,1] 12
def p28s149_13 : AnchorState := p28s149.child ![28,28,1] 13
def p28s149_14 : AnchorState := p28s149.child ![28,28,1] 14
def p28s149_15 : AnchorState := p28s149.child ![28,28,1] 15
def p28s149_16 : AnchorState := p28s149.child ![28,28,1] 16
def p28s149_17 : AnchorState := p28s149.child ![28,28,1] 17
def p28s149_18 : AnchorState := p28s149.child ![28,28,1] 18
def p28s149_0_2 : AnchorState := p28s149_0.child ![28,28,1] 2
def p28s149_1_1 : AnchorState := p28s149_1.child ![28,28,1] 1
def p28s149_1_3 : AnchorState := p28s149_1.child ![28,28,1] 3
def p28s149_1_5 : AnchorState := p28s149_1.child ![28,28,1] 5
def p28s149_1_7 : AnchorState := p28s149_1.child ![28,28,1] 7
def p28s149_2_3 : AnchorState := p28s149_2.child ![28,28,1] 3
def p28s149_3_1 : AnchorState := p28s149_3.child ![28,28,1] 1
def p28s149_3_3 : AnchorState := p28s149_3.child ![28,28,1] 3
def p28s149_3_7 : AnchorState := p28s149_3.child ![28,28,1] 7
def p28s149_5_1 : AnchorState := p28s149_5.child ![28,28,1] 1
def p28s149_5_3 : AnchorState := p28s149_5.child ![28,28,1] 3
def p28s149_7_0 : AnchorState := p28s149_7.child ![28,28,1] 0
def p28s149_7_1 : AnchorState := p28s149_7.child ![28,28,1] 1
def p28s149_9_0 : AnchorState := p28s149_9.child ![28,28,1] 0
def p28s149_9_1 : AnchorState := p28s149_9.child ![28,28,1] 1
def p28s149_9_2 : AnchorState := p28s149_9.child ![28,28,1] 2
end AstraSquares.Exact

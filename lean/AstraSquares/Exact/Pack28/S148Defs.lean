import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s148R : List Shape := [(1,1,24),(1,2,23),(1,3,20),(1,4,19),(1,5,18),(1,6,17),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s148 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s148R⟩
def p28s148_0 : AnchorState := p28s148.child ![28,28,1] 0
def p28s148_1 : AnchorState := p28s148.child ![28,28,1] 1
def p28s148_2 : AnchorState := p28s148.child ![28,28,1] 2
def p28s148_3 : AnchorState := p28s148.child ![28,28,1] 3
def p28s148_4 : AnchorState := p28s148.child ![28,28,1] 4
def p28s148_5 : AnchorState := p28s148.child ![28,28,1] 5
def p28s148_6 : AnchorState := p28s148.child ![28,28,1] 6
def p28s148_7 : AnchorState := p28s148.child ![28,28,1] 7
def p28s148_8 : AnchorState := p28s148.child ![28,28,1] 8
def p28s148_9 : AnchorState := p28s148.child ![28,28,1] 9
def p28s148_10 : AnchorState := p28s148.child ![28,28,1] 10
def p28s148_11 : AnchorState := p28s148.child ![28,28,1] 11
def p28s148_12 : AnchorState := p28s148.child ![28,28,1] 12
def p28s148_13 : AnchorState := p28s148.child ![28,28,1] 13
def p28s148_14 : AnchorState := p28s148.child ![28,28,1] 14
def p28s148_15 : AnchorState := p28s148.child ![28,28,1] 15
def p28s148_16 : AnchorState := p28s148.child ![28,28,1] 16
def p28s148_17 : AnchorState := p28s148.child ![28,28,1] 17
def p28s148_18 : AnchorState := p28s148.child ![28,28,1] 18
def p28s148_0_2 : AnchorState := p28s148_0.child ![28,28,1] 2
def p28s148_1_1 : AnchorState := p28s148_1.child ![28,28,1] 1
def p28s148_1_3 : AnchorState := p28s148_1.child ![28,28,1] 3
def p28s148_1_5 : AnchorState := p28s148_1.child ![28,28,1] 5
def p28s148_1_7 : AnchorState := p28s148_1.child ![28,28,1] 7
def p28s148_2_3 : AnchorState := p28s148_2.child ![28,28,1] 3
def p28s148_3_1 : AnchorState := p28s148_3.child ![28,28,1] 1
def p28s148_3_3 : AnchorState := p28s148_3.child ![28,28,1] 3
def p28s148_3_5 : AnchorState := p28s148_3.child ![28,28,1] 5
def p28s148_5_1 : AnchorState := p28s148_5.child ![28,28,1] 1
def p28s148_5_3 : AnchorState := p28s148_5.child ![28,28,1] 3
def p28s148_7_0 : AnchorState := p28s148_7.child ![28,28,1] 0
def p28s148_7_1 : AnchorState := p28s148_7.child ![28,28,1] 1
def p28s148_7_3 : AnchorState := p28s148_7.child ![28,28,1] 3
def p28s148_9_0 : AnchorState := p28s148_9.child ![28,28,1] 0
def p28s148_9_1 : AnchorState := p28s148_9.child ![28,28,1] 1
end AstraSquares.Exact

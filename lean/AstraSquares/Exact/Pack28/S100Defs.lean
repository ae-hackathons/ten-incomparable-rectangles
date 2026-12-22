import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s100R : List Shape := [(1,1,26),(1,2,24),(1,3,23),(1,4,20),(1,5,17),(1,6,15),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s100 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s100R⟩
def p28s100_0 : AnchorState := p28s100.child ![28,28,1] 0
def p28s100_1 : AnchorState := p28s100.child ![28,28,1] 1
def p28s100_2 : AnchorState := p28s100.child ![28,28,1] 2
def p28s100_3 : AnchorState := p28s100.child ![28,28,1] 3
def p28s100_5 : AnchorState := p28s100.child ![28,28,1] 5
def p28s100_6 : AnchorState := p28s100.child ![28,28,1] 6
def p28s100_7 : AnchorState := p28s100.child ![28,28,1] 7
def p28s100_9 : AnchorState := p28s100.child ![28,28,1] 9
def p28s100_11 : AnchorState := p28s100.child ![28,28,1] 11
def p28s100_12 : AnchorState := p28s100.child ![28,28,1] 12
def p28s100_13 : AnchorState := p28s100.child ![28,28,1] 13
def p28s100_14 : AnchorState := p28s100.child ![28,28,1] 14
def p28s100_15 : AnchorState := p28s100.child ![28,28,1] 15
def p28s100_16 : AnchorState := p28s100.child ![28,28,1] 16
def p28s100_17 : AnchorState := p28s100.child ![28,28,1] 17
def p28s100_18 : AnchorState := p28s100.child ![28,28,1] 18
def p28s100_0_0 : AnchorState := p28s100_0.child ![28,28,1] 0
def p28s100_1_1 : AnchorState := p28s100_1.child ![28,28,1] 1
def p28s100_1_3 : AnchorState := p28s100_1.child ![28,28,1] 3
def p28s100_1_5 : AnchorState := p28s100_1.child ![28,28,1] 5
def p28s100_2_2 : AnchorState := p28s100_2.child ![28,28,1] 2
def p28s100_3_0 : AnchorState := p28s100_3.child ![28,28,1] 0
def p28s100_3_1 : AnchorState := p28s100_3.child ![28,28,1] 1
def p28s100_3_3 : AnchorState := p28s100_3.child ![28,28,1] 3
def p28s100_5_0 : AnchorState := p28s100_5.child ![28,28,1] 0
def p28s100_5_2 : AnchorState := p28s100_5.child ![28,28,1] 2
def p28s100_7_0 : AnchorState := p28s100_7.child ![28,28,1] 0
def p28s100_7_1 : AnchorState := p28s100_7.child ![28,28,1] 1
end AstraSquares.Exact

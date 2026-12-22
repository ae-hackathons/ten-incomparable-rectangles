import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s66R : List Shape := [(1,1,27),(1,2,25),(1,3,21),(1,4,19),(1,5,17),(1,6,15),(1,7,14),(1,8,12),(1,9,11),(1,10,10)]
def p28s66 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s66R⟩
def p28s66_1 : AnchorState := p28s66.child ![28,28,1] 1
def p28s66_3 : AnchorState := p28s66.child ![28,28,1] 3
def p28s66_4 : AnchorState := p28s66.child ![28,28,1] 4
def p28s66_5 : AnchorState := p28s66.child ![28,28,1] 5
def p28s66_7 : AnchorState := p28s66.child ![28,28,1] 7
def p28s66_9 : AnchorState := p28s66.child ![28,28,1] 9
def p28s66_10 : AnchorState := p28s66.child ![28,28,1] 10
def p28s66_11 : AnchorState := p28s66.child ![28,28,1] 11
def p28s66_12 : AnchorState := p28s66.child ![28,28,1] 12
def p28s66_13 : AnchorState := p28s66.child ![28,28,1] 13
def p28s66_14 : AnchorState := p28s66.child ![28,28,1] 14
def p28s66_15 : AnchorState := p28s66.child ![28,28,1] 15
def p28s66_16 : AnchorState := p28s66.child ![28,28,1] 16
def p28s66_17 : AnchorState := p28s66.child ![28,28,1] 17
def p28s66_18 : AnchorState := p28s66.child ![28,28,1] 18
def p28s66_1_1 : AnchorState := p28s66_1.child ![28,28,1] 1
def p28s66_1_3 : AnchorState := p28s66_1.child ![28,28,1] 3
def p28s66_1_9 : AnchorState := p28s66_1.child ![28,28,1] 9
def p28s66_3_0 : AnchorState := p28s66_3.child ![28,28,1] 0
def p28s66_3_2 : AnchorState := p28s66_3.child ![28,28,1] 2
def p28s66_5_0 : AnchorState := p28s66_5.child ![28,28,1] 0
def p28s66_5_2 : AnchorState := p28s66_5.child ![28,28,1] 2
def p28s66_11_0 : AnchorState := p28s66_11.child ![28,28,1] 0
end AstraSquares.Exact

import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s25R : List Shape := [(1,1,28),(1,2,25),(1,3,21),(1,4,19),(1,5,17),(1,6,16),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s25 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s25R⟩
def p28s25_0 : AnchorState := p28s25.child ![28,28,1] 0
def p28s25_1 : AnchorState := p28s25.child ![28,28,1] 1
def p28s25_3 : AnchorState := p28s25.child ![28,28,1] 3
def p28s25_4 : AnchorState := p28s25.child ![28,28,1] 4
def p28s25_5 : AnchorState := p28s25.child ![28,28,1] 5
def p28s25_7 : AnchorState := p28s25.child ![28,28,1] 7
def p28s25_9 : AnchorState := p28s25.child ![28,28,1] 9
def p28s25_10 : AnchorState := p28s25.child ![28,28,1] 10
def p28s25_11 : AnchorState := p28s25.child ![28,28,1] 11
def p28s25_12 : AnchorState := p28s25.child ![28,28,1] 12
def p28s25_13 : AnchorState := p28s25.child ![28,28,1] 13
def p28s25_14 : AnchorState := p28s25.child ![28,28,1] 14
def p28s25_15 : AnchorState := p28s25.child ![28,28,1] 15
def p28s25_16 : AnchorState := p28s25.child ![28,28,1] 16
def p28s25_17 : AnchorState := p28s25.child ![28,28,1] 17
def p28s25_18 : AnchorState := p28s25.child ![28,28,1] 18
def p28s25_0_1 : AnchorState := p28s25_0.child ![28,28,1] 1
def p28s25_0_3 : AnchorState := p28s25_0.child ![28,28,1] 3
def p28s25_0_5 : AnchorState := p28s25_0.child ![28,28,1] 5
def p28s25_0_7 : AnchorState := p28s25_0.child ![28,28,1] 7
def p28s25_1_1 : AnchorState := p28s25_1.child ![28,28,1] 1
def p28s25_1_3 : AnchorState := p28s25_1.child ![28,28,1] 3
def p28s25_1_5 : AnchorState := p28s25_1.child ![28,28,1] 5
def p28s25_1_9 : AnchorState := p28s25_1.child ![28,28,1] 9
def p28s25_3_0 : AnchorState := p28s25_3.child ![28,28,1] 0
def p28s25_3_2 : AnchorState := p28s25_3.child ![28,28,1] 2
def p28s25_3_4 : AnchorState := p28s25_3.child ![28,28,1] 4
def p28s25_5_0 : AnchorState := p28s25_5.child ![28,28,1] 0
def p28s25_5_2 : AnchorState := p28s25_5.child ![28,28,1] 2
def p28s25_7_0 : AnchorState := p28s25_7.child ![28,28,1] 0
def p28s25_7_1 : AnchorState := p28s25_7.child ![28,28,1] 1
def p28s25_11_0 : AnchorState := p28s25_11.child ![28,28,1] 0
end AstraSquares.Exact

import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s74R : List Shape := [(1,1,27),(1,2,24),(1,3,21),(1,4,20),(1,5,18),(1,6,15),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s74 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s74R⟩
def p28s74_1 : AnchorState := p28s74.child ![28,28,1] 1
def p28s74_3 : AnchorState := p28s74.child ![28,28,1] 3
def p28s74_4 : AnchorState := p28s74.child ![28,28,1] 4
def p28s74_5 : AnchorState := p28s74.child ![28,28,1] 5
def p28s74_6 : AnchorState := p28s74.child ![28,28,1] 6
def p28s74_7 : AnchorState := p28s74.child ![28,28,1] 7
def p28s74_8 : AnchorState := p28s74.child ![28,28,1] 8
def p28s74_9 : AnchorState := p28s74.child ![28,28,1] 9
def p28s74_10 : AnchorState := p28s74.child ![28,28,1] 10
def p28s74_11 : AnchorState := p28s74.child ![28,28,1] 11
def p28s74_12 : AnchorState := p28s74.child ![28,28,1] 12
def p28s74_13 : AnchorState := p28s74.child ![28,28,1] 13
def p28s74_14 : AnchorState := p28s74.child ![28,28,1] 14
def p28s74_15 : AnchorState := p28s74.child ![28,28,1] 15
def p28s74_16 : AnchorState := p28s74.child ![28,28,1] 16
def p28s74_17 : AnchorState := p28s74.child ![28,28,1] 17
def p28s74_18 : AnchorState := p28s74.child ![28,28,1] 18
def p28s74_1_1 : AnchorState := p28s74_1.child ![28,28,1] 1
def p28s74_1_3 : AnchorState := p28s74_1.child ![28,28,1] 3
def p28s74_1_5 : AnchorState := p28s74_1.child ![28,28,1] 5
def p28s74_3_0 : AnchorState := p28s74_3.child ![28,28,1] 0
def p28s74_3_2 : AnchorState := p28s74_3.child ![28,28,1] 2
def p28s74_3_4 : AnchorState := p28s74_3.child ![28,28,1] 4
def p28s74_5_0 : AnchorState := p28s74_5.child ![28,28,1] 0
def p28s74_5_2 : AnchorState := p28s74_5.child ![28,28,1] 2
def p28s74_7_0 : AnchorState := p28s74_7.child ![28,28,1] 0
def p28s74_7_2 : AnchorState := p28s74_7.child ![28,28,1] 2
end AstraSquares.Exact

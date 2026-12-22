import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s150R : List Shape := [(1,1,24),(1,2,23),(1,3,19),(1,4,18),(1,5,17),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,10,10)]
def p28s150 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s150R⟩
def p28s150_0 : AnchorState := p28s150.child ![28,28,1] 0
def p28s150_1 : AnchorState := p28s150.child ![28,28,1] 1
def p28s150_2 : AnchorState := p28s150.child ![28,28,1] 2
def p28s150_3 : AnchorState := p28s150.child ![28,28,1] 3
def p28s150_4 : AnchorState := p28s150.child ![28,28,1] 4
def p28s150_5 : AnchorState := p28s150.child ![28,28,1] 5
def p28s150_6 : AnchorState := p28s150.child ![28,28,1] 6
def p28s150_7 : AnchorState := p28s150.child ![28,28,1] 7
def p28s150_8 : AnchorState := p28s150.child ![28,28,1] 8
def p28s150_9 : AnchorState := p28s150.child ![28,28,1] 9
def p28s150_10 : AnchorState := p28s150.child ![28,28,1] 10
def p28s150_11 : AnchorState := p28s150.child ![28,28,1] 11
def p28s150_12 : AnchorState := p28s150.child ![28,28,1] 12
def p28s150_13 : AnchorState := p28s150.child ![28,28,1] 13
def p28s150_14 : AnchorState := p28s150.child ![28,28,1] 14
def p28s150_15 : AnchorState := p28s150.child ![28,28,1] 15
def p28s150_16 : AnchorState := p28s150.child ![28,28,1] 16
def p28s150_17 : AnchorState := p28s150.child ![28,28,1] 17
def p28s150_18 : AnchorState := p28s150.child ![28,28,1] 18
def p28s150_0_2 : AnchorState := p28s150_0.child ![28,28,1] 2
def p28s150_1_1 : AnchorState := p28s150_1.child ![28,28,1] 1
def p28s150_1_3 : AnchorState := p28s150_1.child ![28,28,1] 3
def p28s150_1_5 : AnchorState := p28s150_1.child ![28,28,1] 5
def p28s150_2_3 : AnchorState := p28s150_2.child ![28,28,1] 3
def p28s150_3_1 : AnchorState := p28s150_3.child ![28,28,1] 1
def p28s150_3_3 : AnchorState := p28s150_3.child ![28,28,1] 3
def p28s150_5_1 : AnchorState := p28s150_5.child ![28,28,1] 1
def p28s150_5_3 : AnchorState := p28s150_5.child ![28,28,1] 3
def p28s150_7_0 : AnchorState := p28s150_7.child ![28,28,1] 0
def p28s150_7_1 : AnchorState := p28s150_7.child ![28,28,1] 1
def p28s150_9_1 : AnchorState := p28s150_9.child ![28,28,1] 1
end AstraSquares.Exact

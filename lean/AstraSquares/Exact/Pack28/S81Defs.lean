import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s81R : List Shape := [(1,1,27),(1,2,23),(1,3,21),(1,4,19),(1,5,18),(1,6,16),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s81 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s81R⟩
def p28s81_1 : AnchorState := p28s81.child ![28,28,1] 1
def p28s81_3 : AnchorState := p28s81.child ![28,28,1] 3
def p28s81_4 : AnchorState := p28s81.child ![28,28,1] 4
def p28s81_5 : AnchorState := p28s81.child ![28,28,1] 5
def p28s81_6 : AnchorState := p28s81.child ![28,28,1] 6
def p28s81_7 : AnchorState := p28s81.child ![28,28,1] 7
def p28s81_8 : AnchorState := p28s81.child ![28,28,1] 8
def p28s81_9 : AnchorState := p28s81.child ![28,28,1] 9
def p28s81_10 : AnchorState := p28s81.child ![28,28,1] 10
def p28s81_11 : AnchorState := p28s81.child ![28,28,1] 11
def p28s81_12 : AnchorState := p28s81.child ![28,28,1] 12
def p28s81_13 : AnchorState := p28s81.child ![28,28,1] 13
def p28s81_14 : AnchorState := p28s81.child ![28,28,1] 14
def p28s81_15 : AnchorState := p28s81.child ![28,28,1] 15
def p28s81_16 : AnchorState := p28s81.child ![28,28,1] 16
def p28s81_17 : AnchorState := p28s81.child ![28,28,1] 17
def p28s81_18 : AnchorState := p28s81.child ![28,28,1] 18
def p28s81_1_1 : AnchorState := p28s81_1.child ![28,28,1] 1
def p28s81_1_3 : AnchorState := p28s81_1.child ![28,28,1] 3
def p28s81_1_5 : AnchorState := p28s81_1.child ![28,28,1] 5
def p28s81_1_9 : AnchorState := p28s81_1.child ![28,28,1] 9
def p28s81_3_0 : AnchorState := p28s81_3.child ![28,28,1] 0
def p28s81_3_2 : AnchorState := p28s81_3.child ![28,28,1] 2
def p28s81_3_4 : AnchorState := p28s81_3.child ![28,28,1] 4
def p28s81_5_0 : AnchorState := p28s81_5.child ![28,28,1] 0
def p28s81_5_2 : AnchorState := p28s81_5.child ![28,28,1] 2
def p28s81_7_0 : AnchorState := p28s81_7.child ![28,28,1] 0
def p28s81_7_2 : AnchorState := p28s81_7.child ![28,28,1] 2
def p28s81_11_0 : AnchorState := p28s81_11.child ![28,28,1] 0
end AstraSquares.Exact

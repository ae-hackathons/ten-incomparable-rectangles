import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s143R : List Shape := [(1,1,24),(1,2,23),(1,3,22),(1,4,19),(1,5,18),(1,6,16),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s143 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s143R⟩
def p28s143_0 : AnchorState := p28s143.child ![28,28,1] 0
def p28s143_1 : AnchorState := p28s143.child ![28,28,1] 1
def p28s143_2 : AnchorState := p28s143.child ![28,28,1] 2
def p28s143_3 : AnchorState := p28s143.child ![28,28,1] 3
def p28s143_4 : AnchorState := p28s143.child ![28,28,1] 4
def p28s143_5 : AnchorState := p28s143.child ![28,28,1] 5
def p28s143_6 : AnchorState := p28s143.child ![28,28,1] 6
def p28s143_7 : AnchorState := p28s143.child ![28,28,1] 7
def p28s143_8 : AnchorState := p28s143.child ![28,28,1] 8
def p28s143_9 : AnchorState := p28s143.child ![28,28,1] 9
def p28s143_10 : AnchorState := p28s143.child ![28,28,1] 10
def p28s143_11 : AnchorState := p28s143.child ![28,28,1] 11
def p28s143_12 : AnchorState := p28s143.child ![28,28,1] 12
def p28s143_13 : AnchorState := p28s143.child ![28,28,1] 13
def p28s143_14 : AnchorState := p28s143.child ![28,28,1] 14
def p28s143_15 : AnchorState := p28s143.child ![28,28,1] 15
def p28s143_16 : AnchorState := p28s143.child ![28,28,1] 16
def p28s143_17 : AnchorState := p28s143.child ![28,28,1] 17
def p28s143_18 : AnchorState := p28s143.child ![28,28,1] 18
def p28s143_0_2 : AnchorState := p28s143_0.child ![28,28,1] 2
def p28s143_1_1 : AnchorState := p28s143_1.child ![28,28,1] 1
def p28s143_1_3 : AnchorState := p28s143_1.child ![28,28,1] 3
def p28s143_1_5 : AnchorState := p28s143_1.child ![28,28,1] 5
def p28s143_1_7 : AnchorState := p28s143_1.child ![28,28,1] 7
def p28s143_2_3 : AnchorState := p28s143_2.child ![28,28,1] 3
def p28s143_3_1 : AnchorState := p28s143_3.child ![28,28,1] 1
def p28s143_3_3 : AnchorState := p28s143_3.child ![28,28,1] 3
def p28s143_3_5 : AnchorState := p28s143_3.child ![28,28,1] 5
def p28s143_4_4 : AnchorState := p28s143_4.child ![28,28,1] 4
def p28s143_5_1 : AnchorState := p28s143_5.child ![28,28,1] 1
def p28s143_5_3 : AnchorState := p28s143_5.child ![28,28,1] 3
def p28s143_7_0 : AnchorState := p28s143_7.child ![28,28,1] 0
def p28s143_7_1 : AnchorState := p28s143_7.child ![28,28,1] 1
def p28s143_7_3 : AnchorState := p28s143_7.child ![28,28,1] 3
def p28s143_9_0 : AnchorState := p28s143_9.child ![28,28,1] 0
def p28s143_9_1 : AnchorState := p28s143_9.child ![28,28,1] 1
def p28s143_11_2 : AnchorState := p28s143_11.child ![28,28,1] 2
end AstraSquares.Exact

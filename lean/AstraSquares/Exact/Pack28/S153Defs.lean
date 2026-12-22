import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s153R : List Shape := [(1,1,24),(1,2,22),(1,3,20),(1,4,19),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,10,10)]
def p28s153 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s153R⟩
def p28s153_0 : AnchorState := p28s153.child ![28,28,1] 0
def p28s153_1 : AnchorState := p28s153.child ![28,28,1] 1
def p28s153_2 : AnchorState := p28s153.child ![28,28,1] 2
def p28s153_3 : AnchorState := p28s153.child ![28,28,1] 3
def p28s153_4 : AnchorState := p28s153.child ![28,28,1] 4
def p28s153_5 : AnchorState := p28s153.child ![28,28,1] 5
def p28s153_6 : AnchorState := p28s153.child ![28,28,1] 6
def p28s153_7 : AnchorState := p28s153.child ![28,28,1] 7
def p28s153_8 : AnchorState := p28s153.child ![28,28,1] 8
def p28s153_9 : AnchorState := p28s153.child ![28,28,1] 9
def p28s153_10 : AnchorState := p28s153.child ![28,28,1] 10
def p28s153_11 : AnchorState := p28s153.child ![28,28,1] 11
def p28s153_12 : AnchorState := p28s153.child ![28,28,1] 12
def p28s153_13 : AnchorState := p28s153.child ![28,28,1] 13
def p28s153_14 : AnchorState := p28s153.child ![28,28,1] 14
def p28s153_15 : AnchorState := p28s153.child ![28,28,1] 15
def p28s153_16 : AnchorState := p28s153.child ![28,28,1] 16
def p28s153_17 : AnchorState := p28s153.child ![28,28,1] 17
def p28s153_18 : AnchorState := p28s153.child ![28,28,1] 18
def p28s153_0_2 : AnchorState := p28s153_0.child ![28,28,1] 2
def p28s153_1_1 : AnchorState := p28s153_1.child ![28,28,1] 1
def p28s153_1_3 : AnchorState := p28s153_1.child ![28,28,1] 3
def p28s153_1_7 : AnchorState := p28s153_1.child ![28,28,1] 7
def p28s153_2_4 : AnchorState := p28s153_2.child ![28,28,1] 4
def p28s153_3_1 : AnchorState := p28s153_3.child ![28,28,1] 1
def p28s153_3_3 : AnchorState := p28s153_3.child ![28,28,1] 3
def p28s153_5_1 : AnchorState := p28s153_5.child ![28,28,1] 1
def p28s153_5_3 : AnchorState := p28s153_5.child ![28,28,1] 3
def p28s153_6_7 : AnchorState := p28s153_6.child ![28,28,1] 7
def p28s153_7_0 : AnchorState := p28s153_7.child ![28,28,1] 0
def p28s153_9_0 : AnchorState := p28s153_9.child ![28,28,1] 0
def p28s153_11_1 : AnchorState := p28s153_11.child ![28,28,1] 1
def p28s153_17_3 : AnchorState := p28s153_17.child ![28,28,1] 3
end AstraSquares.Exact

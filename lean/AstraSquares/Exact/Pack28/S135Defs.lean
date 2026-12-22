import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s135R : List Shape := [(1,1,25),(1,2,22),(1,3,21),(1,4,18),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,10,10)]
def p28s135 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s135R⟩
def p28s135_0 : AnchorState := p28s135.child ![28,28,1] 0
def p28s135_1 : AnchorState := p28s135.child ![28,28,1] 1
def p28s135_2 : AnchorState := p28s135.child ![28,28,1] 2
def p28s135_3 : AnchorState := p28s135.child ![28,28,1] 3
def p28s135_4 : AnchorState := p28s135.child ![28,28,1] 4
def p28s135_5 : AnchorState := p28s135.child ![28,28,1] 5
def p28s135_6 : AnchorState := p28s135.child ![28,28,1] 6
def p28s135_7 : AnchorState := p28s135.child ![28,28,1] 7
def p28s135_8 : AnchorState := p28s135.child ![28,28,1] 8
def p28s135_9 : AnchorState := p28s135.child ![28,28,1] 9
def p28s135_10 : AnchorState := p28s135.child ![28,28,1] 10
def p28s135_11 : AnchorState := p28s135.child ![28,28,1] 11
def p28s135_12 : AnchorState := p28s135.child ![28,28,1] 12
def p28s135_13 : AnchorState := p28s135.child ![28,28,1] 13
def p28s135_14 : AnchorState := p28s135.child ![28,28,1] 14
def p28s135_15 : AnchorState := p28s135.child ![28,28,1] 15
def p28s135_16 : AnchorState := p28s135.child ![28,28,1] 16
def p28s135_17 : AnchorState := p28s135.child ![28,28,1] 17
def p28s135_18 : AnchorState := p28s135.child ![28,28,1] 18
def p28s135_0_1 : AnchorState := p28s135_0.child ![28,28,1] 1
def p28s135_1_1 : AnchorState := p28s135_1.child ![28,28,1] 1
def p28s135_1_3 : AnchorState := p28s135_1.child ![28,28,1] 3
def p28s135_1_5 : AnchorState := p28s135_1.child ![28,28,1] 5
def p28s135_1_7 : AnchorState := p28s135_1.child ![28,28,1] 7
def p28s135_2_4 : AnchorState := p28s135_2.child ![28,28,1] 4
def p28s135_3_1 : AnchorState := p28s135_3.child ![28,28,1] 1
def p28s135_3_3 : AnchorState := p28s135_3.child ![28,28,1] 3
def p28s135_5_0 : AnchorState := p28s135_5.child ![28,28,1] 0
def p28s135_5_1 : AnchorState := p28s135_5.child ![28,28,1] 1
def p28s135_5_3 : AnchorState := p28s135_5.child ![28,28,1] 3
def p28s135_7_0 : AnchorState := p28s135_7.child ![28,28,1] 0
def p28s135_9_0 : AnchorState := p28s135_9.child ![28,28,1] 0
def p28s135_11_1 : AnchorState := p28s135_11.child ![28,28,1] 1
end AstraSquares.Exact

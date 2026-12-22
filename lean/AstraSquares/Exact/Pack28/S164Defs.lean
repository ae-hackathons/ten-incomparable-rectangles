import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s164R : List Shape := [(1,1,23),(1,2,21),(1,3,19),(1,4,18),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,10,11)]
def p28s164 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s164R⟩
def p28s164_0 : AnchorState := p28s164.child ![28,28,1] 0
def p28s164_1 : AnchorState := p28s164.child ![28,28,1] 1
def p28s164_2 : AnchorState := p28s164.child ![28,28,1] 2
def p28s164_3 : AnchorState := p28s164.child ![28,28,1] 3
def p28s164_4 : AnchorState := p28s164.child ![28,28,1] 4
def p28s164_5 : AnchorState := p28s164.child ![28,28,1] 5
def p28s164_6 : AnchorState := p28s164.child ![28,28,1] 6
def p28s164_7 : AnchorState := p28s164.child ![28,28,1] 7
def p28s164_8 : AnchorState := p28s164.child ![28,28,1] 8
def p28s164_9 : AnchorState := p28s164.child ![28,28,1] 9
def p28s164_10 : AnchorState := p28s164.child ![28,28,1] 10
def p28s164_11 : AnchorState := p28s164.child ![28,28,1] 11
def p28s164_12 : AnchorState := p28s164.child ![28,28,1] 12
def p28s164_13 : AnchorState := p28s164.child ![28,28,1] 13
def p28s164_14 : AnchorState := p28s164.child ![28,28,1] 14
def p28s164_15 : AnchorState := p28s164.child ![28,28,1] 15
def p28s164_16 : AnchorState := p28s164.child ![28,28,1] 16
def p28s164_17 : AnchorState := p28s164.child ![28,28,1] 17
def p28s164_18 : AnchorState := p28s164.child ![28,28,1] 18
def p28s164_19 : AnchorState := p28s164.child ![28,28,1] 19
def p28s164_0_3 : AnchorState := p28s164_0.child ![28,28,1] 3
def p28s164_1_1 : AnchorState := p28s164_1.child ![28,28,1] 1
def p28s164_1_3 : AnchorState := p28s164_1.child ![28,28,1] 3
def p28s164_1_5 : AnchorState := p28s164_1.child ![28,28,1] 5
def p28s164_1_7 : AnchorState := p28s164_1.child ![28,28,1] 7
def p28s164_1_9 : AnchorState := p28s164_1.child ![28,28,1] 9
def p28s164_3_1 : AnchorState := p28s164_3.child ![28,28,1] 1
def p28s164_3_3 : AnchorState := p28s164_3.child ![28,28,1] 3
def p28s164_3_11 : AnchorState := p28s164_3.child ![28,28,1] 11
def p28s164_5_1 : AnchorState := p28s164_5.child ![28,28,1] 1
def p28s164_5_3 : AnchorState := p28s164_5.child ![28,28,1] 3
def p28s164_5_5 : AnchorState := p28s164_5.child ![28,28,1] 5
def p28s164_7_1 : AnchorState := p28s164_7.child ![28,28,1] 1
def p28s164_7_5 : AnchorState := p28s164_7.child ![28,28,1] 5
def p28s164_9_0 : AnchorState := p28s164_9.child ![28,28,1] 0
def p28s164_9_1 : AnchorState := p28s164_9.child ![28,28,1] 1
def p28s164_11_0 : AnchorState := p28s164_11.child ![28,28,1] 0
end AstraSquares.Exact

import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s31R : List Shape := [(1,1,28),(1,2,24),(1,3,23),(1,4,17),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,11),(1,10,10)]
def p28s31 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s31R⟩
def p28s31_0 : AnchorState := p28s31.child ![28,28,1] 0
def p28s31_1 : AnchorState := p28s31.child ![28,28,1] 1
def p28s31_2 : AnchorState := p28s31.child ![28,28,1] 2
def p28s31_3 : AnchorState := p28s31.child ![28,28,1] 3
def p28s31_5 : AnchorState := p28s31.child ![28,28,1] 5
def p28s31_6 : AnchorState := p28s31.child ![28,28,1] 6
def p28s31_7 : AnchorState := p28s31.child ![28,28,1] 7
def p28s31_9 : AnchorState := p28s31.child ![28,28,1] 9
def p28s31_11 : AnchorState := p28s31.child ![28,28,1] 11
def p28s31_12 : AnchorState := p28s31.child ![28,28,1] 12
def p28s31_13 : AnchorState := p28s31.child ![28,28,1] 13
def p28s31_14 : AnchorState := p28s31.child ![28,28,1] 14
def p28s31_15 : AnchorState := p28s31.child ![28,28,1] 15
def p28s31_16 : AnchorState := p28s31.child ![28,28,1] 16
def p28s31_17 : AnchorState := p28s31.child ![28,28,1] 17
def p28s31_18 : AnchorState := p28s31.child ![28,28,1] 18
def p28s31_0_1 : AnchorState := p28s31_0.child ![28,28,1] 1
def p28s31_0_3 : AnchorState := p28s31_0.child ![28,28,1] 3
def p28s31_0_5 : AnchorState := p28s31_0.child ![28,28,1] 5
def p28s31_0_7 : AnchorState := p28s31_0.child ![28,28,1] 7
def p28s31_1_1 : AnchorState := p28s31_1.child ![28,28,1] 1
def p28s31_1_3 : AnchorState := p28s31_1.child ![28,28,1] 3
def p28s31_1_5 : AnchorState := p28s31_1.child ![28,28,1] 5
def p28s31_3_0 : AnchorState := p28s31_3.child ![28,28,1] 0
def p28s31_3_2 : AnchorState := p28s31_3.child ![28,28,1] 2
def p28s31_5_0 : AnchorState := p28s31_5.child ![28,28,1] 0
def p28s31_5_2 : AnchorState := p28s31_5.child ![28,28,1] 2
def p28s31_7_0 : AnchorState := p28s31_7.child ![28,28,1] 0
end AstraSquares.Exact

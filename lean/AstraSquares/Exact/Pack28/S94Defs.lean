import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s94R : List Shape := [(1,1,26),(1,2,25),(1,3,23),(1,4,17),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,11),(1,10,10)]
def p28s94 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s94R⟩
def p28s94_0 : AnchorState := p28s94.child ![28,28,1] 0
def p28s94_1 : AnchorState := p28s94.child ![28,28,1] 1
def p28s94_2 : AnchorState := p28s94.child ![28,28,1] 2
def p28s94_3 : AnchorState := p28s94.child ![28,28,1] 3
def p28s94_5 : AnchorState := p28s94.child ![28,28,1] 5
def p28s94_7 : AnchorState := p28s94.child ![28,28,1] 7
def p28s94_9 : AnchorState := p28s94.child ![28,28,1] 9
def p28s94_11 : AnchorState := p28s94.child ![28,28,1] 11
def p28s94_12 : AnchorState := p28s94.child ![28,28,1] 12
def p28s94_13 : AnchorState := p28s94.child ![28,28,1] 13
def p28s94_14 : AnchorState := p28s94.child ![28,28,1] 14
def p28s94_15 : AnchorState := p28s94.child ![28,28,1] 15
def p28s94_16 : AnchorState := p28s94.child ![28,28,1] 16
def p28s94_17 : AnchorState := p28s94.child ![28,28,1] 17
def p28s94_18 : AnchorState := p28s94.child ![28,28,1] 18
def p28s94_0_0 : AnchorState := p28s94_0.child ![28,28,1] 0
def p28s94_1_1 : AnchorState := p28s94_1.child ![28,28,1] 1
def p28s94_1_3 : AnchorState := p28s94_1.child ![28,28,1] 3
def p28s94_1_5 : AnchorState := p28s94_1.child ![28,28,1] 5
def p28s94_2_1 : AnchorState := p28s94_2.child ![28,28,1] 1
def p28s94_3_0 : AnchorState := p28s94_3.child ![28,28,1] 0
def p28s94_3_1 : AnchorState := p28s94_3.child ![28,28,1] 1
def p28s94_3_3 : AnchorState := p28s94_3.child ![28,28,1] 3
def p28s94_5_0 : AnchorState := p28s94_5.child ![28,28,1] 0
def p28s94_5_1 : AnchorState := p28s94_5.child ![28,28,1] 1
def p28s94_5_2 : AnchorState := p28s94_5.child ![28,28,1] 2
def p28s94_7_0 : AnchorState := p28s94_7.child ![28,28,1] 0
end AstraSquares.Exact

import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s130R : List Shape := [(1,1,25),(1,2,23),(1,3,22),(1,4,19),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,11),(1,10,10)]
def p28s130 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s130R⟩
def p28s130_0 : AnchorState := p28s130.child ![28,28,1] 0
def p28s130_1 : AnchorState := p28s130.child ![28,28,1] 1
def p28s130_2 : AnchorState := p28s130.child ![28,28,1] 2
def p28s130_3 : AnchorState := p28s130.child ![28,28,1] 3
def p28s130_4 : AnchorState := p28s130.child ![28,28,1] 4
def p28s130_5 : AnchorState := p28s130.child ![28,28,1] 5
def p28s130_6 : AnchorState := p28s130.child ![28,28,1] 6
def p28s130_7 : AnchorState := p28s130.child ![28,28,1] 7
def p28s130_8 : AnchorState := p28s130.child ![28,28,1] 8
def p28s130_9 : AnchorState := p28s130.child ![28,28,1] 9
def p28s130_10 : AnchorState := p28s130.child ![28,28,1] 10
def p28s130_11 : AnchorState := p28s130.child ![28,28,1] 11
def p28s130_13 : AnchorState := p28s130.child ![28,28,1] 13
def p28s130_14 : AnchorState := p28s130.child ![28,28,1] 14
def p28s130_15 : AnchorState := p28s130.child ![28,28,1] 15
def p28s130_16 : AnchorState := p28s130.child ![28,28,1] 16
def p28s130_17 : AnchorState := p28s130.child ![28,28,1] 17
def p28s130_18 : AnchorState := p28s130.child ![28,28,1] 18
def p28s130_0_1 : AnchorState := p28s130_0.child ![28,28,1] 1
def p28s130_1_1 : AnchorState := p28s130_1.child ![28,28,1] 1
def p28s130_1_3 : AnchorState := p28s130_1.child ![28,28,1] 3
def p28s130_1_5 : AnchorState := p28s130_1.child ![28,28,1] 5
def p28s130_1_7 : AnchorState := p28s130_1.child ![28,28,1] 7
def p28s130_2_3 : AnchorState := p28s130_2.child ![28,28,1] 3
def p28s130_3_1 : AnchorState := p28s130_3.child ![28,28,1] 1
def p28s130_3_3 : AnchorState := p28s130_3.child ![28,28,1] 3
def p28s130_3_5 : AnchorState := p28s130_3.child ![28,28,1] 5
def p28s130_4_4 : AnchorState := p28s130_4.child ![28,28,1] 4
def p28s130_5_0 : AnchorState := p28s130_5.child ![28,28,1] 0
def p28s130_5_1 : AnchorState := p28s130_5.child ![28,28,1] 1
def p28s130_5_3 : AnchorState := p28s130_5.child ![28,28,1] 3
def p28s130_7_0 : AnchorState := p28s130_7.child ![28,28,1] 0
def p28s130_7_2 : AnchorState := p28s130_7.child ![28,28,1] 2
def p28s130_9_0 : AnchorState := p28s130_9.child ![28,28,1] 0
def p28s130_9_1 : AnchorState := p28s130_9.child ![28,28,1] 1
def p28s130_11_2 : AnchorState := p28s130_11.child ![28,28,1] 2
end AstraSquares.Exact

import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s46R : List Shape := [(1,1,28),(1,2,22),(1,3,18),(1,4,17),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,10,11)]
def p28s46 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s46R⟩
def p28s46_0 : AnchorState := p28s46.child ![28,28,1] 0
def p28s46_1 : AnchorState := p28s46.child ![28,28,1] 1
def p28s46_2 : AnchorState := p28s46.child ![28,28,1] 2
def p28s46_3 : AnchorState := p28s46.child ![28,28,1] 3
def p28s46_4 : AnchorState := p28s46.child ![28,28,1] 4
def p28s46_5 : AnchorState := p28s46.child ![28,28,1] 5
def p28s46_6 : AnchorState := p28s46.child ![28,28,1] 6
def p28s46_7 : AnchorState := p28s46.child ![28,28,1] 7
def p28s46_8 : AnchorState := p28s46.child ![28,28,1] 8
def p28s46_9 : AnchorState := p28s46.child ![28,28,1] 9
def p28s46_10 : AnchorState := p28s46.child ![28,28,1] 10
def p28s46_11 : AnchorState := p28s46.child ![28,28,1] 11
def p28s46_12 : AnchorState := p28s46.child ![28,28,1] 12
def p28s46_13 : AnchorState := p28s46.child ![28,28,1] 13
def p28s46_14 : AnchorState := p28s46.child ![28,28,1] 14
def p28s46_15 : AnchorState := p28s46.child ![28,28,1] 15
def p28s46_16 : AnchorState := p28s46.child ![28,28,1] 16
def p28s46_17 : AnchorState := p28s46.child ![28,28,1] 17
def p28s46_18 : AnchorState := p28s46.child ![28,28,1] 18
def p28s46_19 : AnchorState := p28s46.child ![28,28,1] 19
def p28s46_0_1 : AnchorState := p28s46_0.child ![28,28,1] 1
def p28s46_0_3 : AnchorState := p28s46_0.child ![28,28,1] 3
def p28s46_0_5 : AnchorState := p28s46_0.child ![28,28,1] 5
def p28s46_0_7 : AnchorState := p28s46_0.child ![28,28,1] 7
def p28s46_0_9 : AnchorState := p28s46_0.child ![28,28,1] 9
def p28s46_0_13 : AnchorState := p28s46_0.child ![28,28,1] 13
def p28s46_1_1 : AnchorState := p28s46_1.child ![28,28,1] 1
def p28s46_1_3 : AnchorState := p28s46_1.child ![28,28,1] 3
def p28s46_1_5 : AnchorState := p28s46_1.child ![28,28,1] 5
def p28s46_1_7 : AnchorState := p28s46_1.child ![28,28,1] 7
def p28s46_1_11 : AnchorState := p28s46_1.child ![28,28,1] 11
def p28s46_3_0 : AnchorState := p28s46_3.child ![28,28,1] 0
def p28s46_3_2 : AnchorState := p28s46_3.child ![28,28,1] 2
def p28s46_3_6 : AnchorState := p28s46_3.child ![28,28,1] 6
def p28s46_5_0 : AnchorState := p28s46_5.child ![28,28,1] 0
def p28s46_5_2 : AnchorState := p28s46_5.child ![28,28,1] 2
def p28s46_7_0 : AnchorState := p28s46_7.child ![28,28,1] 0
def p28s46_9_0 : AnchorState := p28s46_9.child ![28,28,1] 0
def p28s46_13_0 : AnchorState := p28s46_13.child ![28,28,1] 0
end AstraSquares.Exact

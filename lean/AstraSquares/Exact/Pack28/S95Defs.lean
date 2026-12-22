import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s95R : List Shape := [(1,1,26),(1,2,25),(1,3,22),(1,4,19),(1,5,18),(1,6,15),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s95 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s95R⟩
def p28s95_0 : AnchorState := p28s95.child ![28,28,1] 0
def p28s95_1 : AnchorState := p28s95.child ![28,28,1] 1
def p28s95_2 : AnchorState := p28s95.child ![28,28,1] 2
def p28s95_3 : AnchorState := p28s95.child ![28,28,1] 3
def p28s95_5 : AnchorState := p28s95.child ![28,28,1] 5
def p28s95_7 : AnchorState := p28s95.child ![28,28,1] 7
def p28s95_8 : AnchorState := p28s95.child ![28,28,1] 8
def p28s95_9 : AnchorState := p28s95.child ![28,28,1] 9
def p28s95_10 : AnchorState := p28s95.child ![28,28,1] 10
def p28s95_11 : AnchorState := p28s95.child ![28,28,1] 11
def p28s95_12 : AnchorState := p28s95.child ![28,28,1] 12
def p28s95_13 : AnchorState := p28s95.child ![28,28,1] 13
def p28s95_14 : AnchorState := p28s95.child ![28,28,1] 14
def p28s95_15 : AnchorState := p28s95.child ![28,28,1] 15
def p28s95_16 : AnchorState := p28s95.child ![28,28,1] 16
def p28s95_17 : AnchorState := p28s95.child ![28,28,1] 17
def p28s95_18 : AnchorState := p28s95.child ![28,28,1] 18
def p28s95_0_0 : AnchorState := p28s95_0.child ![28,28,1] 0
def p28s95_1_1 : AnchorState := p28s95_1.child ![28,28,1] 1
def p28s95_1_3 : AnchorState := p28s95_1.child ![28,28,1] 3
def p28s95_1_7 : AnchorState := p28s95_1.child ![28,28,1] 7
def p28s95_2_1 : AnchorState := p28s95_2.child ![28,28,1] 1
def p28s95_3_0 : AnchorState := p28s95_3.child ![28,28,1] 0
def p28s95_3_1 : AnchorState := p28s95_3.child ![28,28,1] 1
def p28s95_3_3 : AnchorState := p28s95_3.child ![28,28,1] 3
def p28s95_3_5 : AnchorState := p28s95_3.child ![28,28,1] 5
def p28s95_5_0 : AnchorState := p28s95_5.child ![28,28,1] 0
def p28s95_5_1 : AnchorState := p28s95_5.child ![28,28,1] 1
def p28s95_5_2 : AnchorState := p28s95_5.child ![28,28,1] 2
def p28s95_7_1 : AnchorState := p28s95_7.child ![28,28,1] 1
def p28s95_9_0 : AnchorState := p28s95_9.child ![28,28,1] 0
end AstraSquares.Exact

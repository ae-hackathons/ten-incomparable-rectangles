import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s41R : List Shape := [(1,1,28),(1,2,23),(1,3,20),(1,4,19),(1,5,17),(1,6,16),(1,7,14),(1,8,12),(1,9,11),(1,10,10)]
def p28s41 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s41R⟩
def p28s41_0 : AnchorState := p28s41.child ![28,28,1] 0
def p28s41_1 : AnchorState := p28s41.child ![28,28,1] 1
def p28s41_3 : AnchorState := p28s41.child ![28,28,1] 3
def p28s41_5 : AnchorState := p28s41.child ![28,28,1] 5
def p28s41_6 : AnchorState := p28s41.child ![28,28,1] 6
def p28s41_7 : AnchorState := p28s41.child ![28,28,1] 7
def p28s41_8 : AnchorState := p28s41.child ![28,28,1] 8
def p28s41_9 : AnchorState := p28s41.child ![28,28,1] 9
def p28s41_10 : AnchorState := p28s41.child ![28,28,1] 10
def p28s41_11 : AnchorState := p28s41.child ![28,28,1] 11
def p28s41_12 : AnchorState := p28s41.child ![28,28,1] 12
def p28s41_13 : AnchorState := p28s41.child ![28,28,1] 13
def p28s41_14 : AnchorState := p28s41.child ![28,28,1] 14
def p28s41_15 : AnchorState := p28s41.child ![28,28,1] 15
def p28s41_16 : AnchorState := p28s41.child ![28,28,1] 16
def p28s41_17 : AnchorState := p28s41.child ![28,28,1] 17
def p28s41_18 : AnchorState := p28s41.child ![28,28,1] 18
def p28s41_0_1 : AnchorState := p28s41_0.child ![28,28,1] 1
def p28s41_0_3 : AnchorState := p28s41_0.child ![28,28,1] 3
def p28s41_0_5 : AnchorState := p28s41_0.child ![28,28,1] 5
def p28s41_0_7 : AnchorState := p28s41_0.child ![28,28,1] 7
def p28s41_0_9 : AnchorState := p28s41_0.child ![28,28,1] 9
def p28s41_1_1 : AnchorState := p28s41_1.child ![28,28,1] 1
def p28s41_1_3 : AnchorState := p28s41_1.child ![28,28,1] 3
def p28s41_1_5 : AnchorState := p28s41_1.child ![28,28,1] 5
def p28s41_1_7 : AnchorState := p28s41_1.child ![28,28,1] 7
def p28s41_3_0 : AnchorState := p28s41_3.child ![28,28,1] 0
def p28s41_3_2 : AnchorState := p28s41_3.child ![28,28,1] 2
def p28s41_5_0 : AnchorState := p28s41_5.child ![28,28,1] 0
def p28s41_5_2 : AnchorState := p28s41_5.child ![28,28,1] 2
def p28s41_7_0 : AnchorState := p28s41_7.child ![28,28,1] 0
def p28s41_9_0 : AnchorState := p28s41_9.child ![28,28,1] 0
end AstraSquares.Exact

import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s160R : List Shape := [(1,1,23),(1,2,22),(1,3,21),(1,4,18),(1,5,17),(1,6,16),(1,7,14),(1,8,13),(1,9,11),(1,10,10)]
def p28s160 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s160R⟩
def p28s160_0 : AnchorState := p28s160.child ![28,28,1] 0
def p28s160_1 : AnchorState := p28s160.child ![28,28,1] 1
def p28s160_2 : AnchorState := p28s160.child ![28,28,1] 2
def p28s160_3 : AnchorState := p28s160.child ![28,28,1] 3
def p28s160_4 : AnchorState := p28s160.child ![28,28,1] 4
def p28s160_5 : AnchorState := p28s160.child ![28,28,1] 5
def p28s160_6 : AnchorState := p28s160.child ![28,28,1] 6
def p28s160_7 : AnchorState := p28s160.child ![28,28,1] 7
def p28s160_8 : AnchorState := p28s160.child ![28,28,1] 8
def p28s160_9 : AnchorState := p28s160.child ![28,28,1] 9
def p28s160_10 : AnchorState := p28s160.child ![28,28,1] 10
def p28s160_11 : AnchorState := p28s160.child ![28,28,1] 11
def p28s160_12 : AnchorState := p28s160.child ![28,28,1] 12
def p28s160_13 : AnchorState := p28s160.child ![28,28,1] 13
def p28s160_14 : AnchorState := p28s160.child ![28,28,1] 14
def p28s160_15 : AnchorState := p28s160.child ![28,28,1] 15
def p28s160_16 : AnchorState := p28s160.child ![28,28,1] 16
def p28s160_17 : AnchorState := p28s160.child ![28,28,1] 17
def p28s160_18 : AnchorState := p28s160.child ![28,28,1] 18
def p28s160_0_3 : AnchorState := p28s160_0.child ![28,28,1] 3
def p28s160_1_1 : AnchorState := p28s160_1.child ![28,28,1] 1
def p28s160_1_3 : AnchorState := p28s160_1.child ![28,28,1] 3
def p28s160_1_5 : AnchorState := p28s160_1.child ![28,28,1] 5
def p28s160_1_7 : AnchorState := p28s160_1.child ![28,28,1] 7
def p28s160_1_9 : AnchorState := p28s160_1.child ![28,28,1] 9
def p28s160_2_4 : AnchorState := p28s160_2.child ![28,28,1] 4
def p28s160_3_1 : AnchorState := p28s160_3.child ![28,28,1] 1
def p28s160_3_3 : AnchorState := p28s160_3.child ![28,28,1] 3
def p28s160_3_7 : AnchorState := p28s160_3.child ![28,28,1] 7
def p28s160_5_1 : AnchorState := p28s160_5.child ![28,28,1] 1
def p28s160_5_3 : AnchorState := p28s160_5.child ![28,28,1] 3
def p28s160_7_1 : AnchorState := p28s160_7.child ![28,28,1] 1
def p28s160_9_0 : AnchorState := p28s160_9.child ![28,28,1] 0
def p28s160_9_1 : AnchorState := p28s160_9.child ![28,28,1] 1
def p28s160_9_3 : AnchorState := p28s160_9.child ![28,28,1] 3
def p28s160_11_1 : AnchorState := p28s160_11.child ![28,28,1] 1
end AstraSquares.Exact

import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s58R : List Shape := [(1,1,27),(1,2,26),(1,3,22),(1,4,17),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,11),(1,10,10)]
def p28s58 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s58R⟩
def p28s58_1 : AnchorState := p28s58.child ![28,28,1] 1
def p28s58_3 : AnchorState := p28s58.child ![28,28,1] 3
def p28s58_5 : AnchorState := p28s58.child ![28,28,1] 5
def p28s58_7 : AnchorState := p28s58.child ![28,28,1] 7
def p28s58_9 : AnchorState := p28s58.child ![28,28,1] 9
def p28s58_10 : AnchorState := p28s58.child ![28,28,1] 10
def p28s58_11 : AnchorState := p28s58.child ![28,28,1] 11
def p28s58_12 : AnchorState := p28s58.child ![28,28,1] 12
def p28s58_13 : AnchorState := p28s58.child ![28,28,1] 13
def p28s58_14 : AnchorState := p28s58.child ![28,28,1] 14
def p28s58_15 : AnchorState := p28s58.child ![28,28,1] 15
def p28s58_16 : AnchorState := p28s58.child ![28,28,1] 16
def p28s58_17 : AnchorState := p28s58.child ![28,28,1] 17
def p28s58_18 : AnchorState := p28s58.child ![28,28,1] 18
def p28s58_1_1 : AnchorState := p28s58_1.child ![28,28,1] 1
def p28s58_1_3 : AnchorState := p28s58_1.child ![28,28,1] 3
def p28s58_1_7 : AnchorState := p28s58_1.child ![28,28,1] 7
def p28s58_3_0 : AnchorState := p28s58_3.child ![28,28,1] 0
def p28s58_3_2 : AnchorState := p28s58_3.child ![28,28,1] 2
def p28s58_5_0 : AnchorState := p28s58_5.child ![28,28,1] 0
def p28s58_5_1 : AnchorState := p28s58_5.child ![28,28,1] 1
def p28s58_9_0 : AnchorState := p28s58_9.child ![28,28,1] 0
end AstraSquares.Exact

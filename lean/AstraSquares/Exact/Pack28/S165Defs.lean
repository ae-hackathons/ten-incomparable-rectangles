import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s165R : List Shape := [(1,1,23),(1,2,19),(1,3,18),(1,4,17),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,11,11)]
def p28s165 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s165R⟩
def p28s165_0 : AnchorState := p28s165.child ![28,28,1] 0
def p28s165_1 : AnchorState := p28s165.child ![28,28,1] 1
def p28s165_2 : AnchorState := p28s165.child ![28,28,1] 2
def p28s165_3 : AnchorState := p28s165.child ![28,28,1] 3
def p28s165_4 : AnchorState := p28s165.child ![28,28,1] 4
def p28s165_5 : AnchorState := p28s165.child ![28,28,1] 5
def p28s165_6 : AnchorState := p28s165.child ![28,28,1] 6
def p28s165_7 : AnchorState := p28s165.child ![28,28,1] 7
def p28s165_8 : AnchorState := p28s165.child ![28,28,1] 8
def p28s165_9 : AnchorState := p28s165.child ![28,28,1] 9
def p28s165_10 : AnchorState := p28s165.child ![28,28,1] 10
def p28s165_11 : AnchorState := p28s165.child ![28,28,1] 11
def p28s165_12 : AnchorState := p28s165.child ![28,28,1] 12
def p28s165_13 : AnchorState := p28s165.child ![28,28,1] 13
def p28s165_14 : AnchorState := p28s165.child ![28,28,1] 14
def p28s165_15 : AnchorState := p28s165.child ![28,28,1] 15
def p28s165_16 : AnchorState := p28s165.child ![28,28,1] 16
def p28s165_17 : AnchorState := p28s165.child ![28,28,1] 17
def p28s165_18 : AnchorState := p28s165.child ![28,28,1] 18
def p28s165_0_3 : AnchorState := p28s165_0.child ![28,28,1] 3
def p28s165_1_1 : AnchorState := p28s165_1.child ![28,28,1] 1
def p28s165_1_3 : AnchorState := p28s165_1.child ![28,28,1] 3
def p28s165_1_5 : AnchorState := p28s165_1.child ![28,28,1] 5
def p28s165_1_7 : AnchorState := p28s165_1.child ![28,28,1] 7
def p28s165_3_1 : AnchorState := p28s165_3.child ![28,28,1] 1
def p28s165_3_3 : AnchorState := p28s165_3.child ![28,28,1] 3
def p28s165_5_1 : AnchorState := p28s165_5.child ![28,28,1] 1
def p28s165_5_3 : AnchorState := p28s165_5.child ![28,28,1] 3
def p28s165_7_1 : AnchorState := p28s165_7.child ![28,28,1] 1
def p28s165_9_0 : AnchorState := p28s165_9.child ![28,28,1] 0
def p28s165_9_1 : AnchorState := p28s165_9.child ![28,28,1] 1
end AstraSquares.Exact

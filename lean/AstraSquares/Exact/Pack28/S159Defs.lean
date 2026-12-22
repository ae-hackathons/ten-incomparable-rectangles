import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s159R : List Shape := [(1,1,23),(1,2,22),(1,3,21),(1,4,19),(1,5,18),(1,6,17),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s159 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s159R⟩
def p28s159_0 : AnchorState := p28s159.child ![28,28,1] 0
def p28s159_1 : AnchorState := p28s159.child ![28,28,1] 1
def p28s159_2 : AnchorState := p28s159.child ![28,28,1] 2
def p28s159_3 : AnchorState := p28s159.child ![28,28,1] 3
def p28s159_4 : AnchorState := p28s159.child ![28,28,1] 4
def p28s159_5 : AnchorState := p28s159.child ![28,28,1] 5
def p28s159_6 : AnchorState := p28s159.child ![28,28,1] 6
def p28s159_7 : AnchorState := p28s159.child ![28,28,1] 7
def p28s159_8 : AnchorState := p28s159.child ![28,28,1] 8
def p28s159_9 : AnchorState := p28s159.child ![28,28,1] 9
def p28s159_10 : AnchorState := p28s159.child ![28,28,1] 10
def p28s159_11 : AnchorState := p28s159.child ![28,28,1] 11
def p28s159_12 : AnchorState := p28s159.child ![28,28,1] 12
def p28s159_13 : AnchorState := p28s159.child ![28,28,1] 13
def p28s159_14 : AnchorState := p28s159.child ![28,28,1] 14
def p28s159_15 : AnchorState := p28s159.child ![28,28,1] 15
def p28s159_16 : AnchorState := p28s159.child ![28,28,1] 16
def p28s159_17 : AnchorState := p28s159.child ![28,28,1] 17
def p28s159_18 : AnchorState := p28s159.child ![28,28,1] 18
def p28s159_0_3 : AnchorState := p28s159_0.child ![28,28,1] 3
def p28s159_1_1 : AnchorState := p28s159_1.child ![28,28,1] 1
def p28s159_1_3 : AnchorState := p28s159_1.child ![28,28,1] 3
def p28s159_1_5 : AnchorState := p28s159_1.child ![28,28,1] 5
def p28s159_1_7 : AnchorState := p28s159_1.child ![28,28,1] 7
def p28s159_1_9 : AnchorState := p28s159_1.child ![28,28,1] 9
def p28s159_2_4 : AnchorState := p28s159_2.child ![28,28,1] 4
def p28s159_3_1 : AnchorState := p28s159_3.child ![28,28,1] 1
def p28s159_3_3 : AnchorState := p28s159_3.child ![28,28,1] 3
def p28s159_3_5 : AnchorState := p28s159_3.child ![28,28,1] 5
def p28s159_5_1 : AnchorState := p28s159_5.child ![28,28,1] 1
def p28s159_5_3 : AnchorState := p28s159_5.child ![28,28,1] 3
def p28s159_7_1 : AnchorState := p28s159_7.child ![28,28,1] 1
def p28s159_7_3 : AnchorState := p28s159_7.child ![28,28,1] 3
def p28s159_9_0 : AnchorState := p28s159_9.child ![28,28,1] 0
def p28s159_9_1 : AnchorState := p28s159_9.child ![28,28,1] 1
def p28s159_11_0 : AnchorState := p28s159_11.child ![28,28,1] 0
def p28s159_11_1 : AnchorState := p28s159_11.child ![28,28,1] 1
end AstraSquares.Exact

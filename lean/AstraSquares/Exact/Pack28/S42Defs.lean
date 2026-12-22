import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s42R : List Shape := [(1,1,28),(1,2,23),(1,3,19),(1,4,18),(1,5,17),(1,6,16),(1,7,15),(1,8,12),(1,9,11),(1,10,10)]
def p28s42 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s42R⟩
def p28s42_0 : AnchorState := p28s42.child ![28,28,1] 0
def p28s42_1 : AnchorState := p28s42.child ![28,28,1] 1
def p28s42_3 : AnchorState := p28s42.child ![28,28,1] 3
def p28s42_4 : AnchorState := p28s42.child ![28,28,1] 4
def p28s42_5 : AnchorState := p28s42.child ![28,28,1] 5
def p28s42_6 : AnchorState := p28s42.child ![28,28,1] 6
def p28s42_7 : AnchorState := p28s42.child ![28,28,1] 7
def p28s42_8 : AnchorState := p28s42.child ![28,28,1] 8
def p28s42_9 : AnchorState := p28s42.child ![28,28,1] 9
def p28s42_10 : AnchorState := p28s42.child ![28,28,1] 10
def p28s42_11 : AnchorState := p28s42.child ![28,28,1] 11
def p28s42_12 : AnchorState := p28s42.child ![28,28,1] 12
def p28s42_13 : AnchorState := p28s42.child ![28,28,1] 13
def p28s42_14 : AnchorState := p28s42.child ![28,28,1] 14
def p28s42_15 : AnchorState := p28s42.child ![28,28,1] 15
def p28s42_16 : AnchorState := p28s42.child ![28,28,1] 16
def p28s42_17 : AnchorState := p28s42.child ![28,28,1] 17
def p28s42_18 : AnchorState := p28s42.child ![28,28,1] 18
def p28s42_0_1 : AnchorState := p28s42_0.child ![28,28,1] 1
def p28s42_0_3 : AnchorState := p28s42_0.child ![28,28,1] 3
def p28s42_0_5 : AnchorState := p28s42_0.child ![28,28,1] 5
def p28s42_0_7 : AnchorState := p28s42_0.child ![28,28,1] 7
def p28s42_0_11 : AnchorState := p28s42_0.child ![28,28,1] 11
def p28s42_1_1 : AnchorState := p28s42_1.child ![28,28,1] 1
def p28s42_1_3 : AnchorState := p28s42_1.child ![28,28,1] 3
def p28s42_1_5 : AnchorState := p28s42_1.child ![28,28,1] 5
def p28s42_1_9 : AnchorState := p28s42_1.child ![28,28,1] 9
def p28s42_3_0 : AnchorState := p28s42_3.child ![28,28,1] 0
def p28s42_3_2 : AnchorState := p28s42_3.child ![28,28,1] 2
def p28s42_5_0 : AnchorState := p28s42_5.child ![28,28,1] 0
def p28s42_5_2 : AnchorState := p28s42_5.child ![28,28,1] 2
def p28s42_7_0 : AnchorState := p28s42_7.child ![28,28,1] 0
def p28s42_11_0 : AnchorState := p28s42_11.child ![28,28,1] 0
end AstraSquares.Exact

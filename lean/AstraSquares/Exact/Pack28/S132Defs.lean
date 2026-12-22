import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s132R : List Shape := [(1,1,25),(1,2,23),(1,3,20),(1,4,18),(1,5,17),(1,6,16),(1,7,15),(1,8,12),(1,9,11),(1,10,10)]
def p28s132 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s132R⟩
def p28s132_0 : AnchorState := p28s132.child ![28,28,1] 0
def p28s132_1 : AnchorState := p28s132.child ![28,28,1] 1
def p28s132_2 : AnchorState := p28s132.child ![28,28,1] 2
def p28s132_3 : AnchorState := p28s132.child ![28,28,1] 3
def p28s132_4 : AnchorState := p28s132.child ![28,28,1] 4
def p28s132_5 : AnchorState := p28s132.child ![28,28,1] 5
def p28s132_6 : AnchorState := p28s132.child ![28,28,1] 6
def p28s132_7 : AnchorState := p28s132.child ![28,28,1] 7
def p28s132_8 : AnchorState := p28s132.child ![28,28,1] 8
def p28s132_9 : AnchorState := p28s132.child ![28,28,1] 9
def p28s132_10 : AnchorState := p28s132.child ![28,28,1] 10
def p28s132_11 : AnchorState := p28s132.child ![28,28,1] 11
def p28s132_12 : AnchorState := p28s132.child ![28,28,1] 12
def p28s132_13 : AnchorState := p28s132.child ![28,28,1] 13
def p28s132_14 : AnchorState := p28s132.child ![28,28,1] 14
def p28s132_15 : AnchorState := p28s132.child ![28,28,1] 15
def p28s132_16 : AnchorState := p28s132.child ![28,28,1] 16
def p28s132_17 : AnchorState := p28s132.child ![28,28,1] 17
def p28s132_18 : AnchorState := p28s132.child ![28,28,1] 18
def p28s132_0_1 : AnchorState := p28s132_0.child ![28,28,1] 1
def p28s132_1_1 : AnchorState := p28s132_1.child ![28,28,1] 1
def p28s132_1_3 : AnchorState := p28s132_1.child ![28,28,1] 3
def p28s132_1_5 : AnchorState := p28s132_1.child ![28,28,1] 5
def p28s132_2_3 : AnchorState := p28s132_2.child ![28,28,1] 3
def p28s132_3_1 : AnchorState := p28s132_3.child ![28,28,1] 1
def p28s132_3_3 : AnchorState := p28s132_3.child ![28,28,1] 3
def p28s132_5_0 : AnchorState := p28s132_5.child ![28,28,1] 0
def p28s132_5_1 : AnchorState := p28s132_5.child ![28,28,1] 1
def p28s132_5_3 : AnchorState := p28s132_5.child ![28,28,1] 3
def p28s132_7_0 : AnchorState := p28s132_7.child ![28,28,1] 0
def p28s132_9_1 : AnchorState := p28s132_9.child ![28,28,1] 1
end AstraSquares.Exact

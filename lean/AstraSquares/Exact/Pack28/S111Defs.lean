import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s111R : List Shape := [(1,1,26),(1,2,23),(1,3,20),(1,4,18),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,10,10)]
def p28s111 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s111R⟩
def p28s111_0 : AnchorState := p28s111.child ![28,28,1] 0
def p28s111_1 : AnchorState := p28s111.child ![28,28,1] 1
def p28s111_2 : AnchorState := p28s111.child ![28,28,1] 2
def p28s111_3 : AnchorState := p28s111.child ![28,28,1] 3
def p28s111_4 : AnchorState := p28s111.child ![28,28,1] 4
def p28s111_5 : AnchorState := p28s111.child ![28,28,1] 5
def p28s111_6 : AnchorState := p28s111.child ![28,28,1] 6
def p28s111_7 : AnchorState := p28s111.child ![28,28,1] 7
def p28s111_8 : AnchorState := p28s111.child ![28,28,1] 8
def p28s111_9 : AnchorState := p28s111.child ![28,28,1] 9
def p28s111_10 : AnchorState := p28s111.child ![28,28,1] 10
def p28s111_11 : AnchorState := p28s111.child ![28,28,1] 11
def p28s111_12 : AnchorState := p28s111.child ![28,28,1] 12
def p28s111_13 : AnchorState := p28s111.child ![28,28,1] 13
def p28s111_14 : AnchorState := p28s111.child ![28,28,1] 14
def p28s111_15 : AnchorState := p28s111.child ![28,28,1] 15
def p28s111_16 : AnchorState := p28s111.child ![28,28,1] 16
def p28s111_17 : AnchorState := p28s111.child ![28,28,1] 17
def p28s111_18 : AnchorState := p28s111.child ![28,28,1] 18
def p28s111_0_0 : AnchorState := p28s111_0.child ![28,28,1] 0
def p28s111_1_1 : AnchorState := p28s111_1.child ![28,28,1] 1
def p28s111_1_3 : AnchorState := p28s111_1.child ![28,28,1] 3
def p28s111_1_5 : AnchorState := p28s111_1.child ![28,28,1] 5
def p28s111_2_3 : AnchorState := p28s111_2.child ![28,28,1] 3
def p28s111_3_0 : AnchorState := p28s111_3.child ![28,28,1] 0
def p28s111_3_1 : AnchorState := p28s111_3.child ![28,28,1] 1
def p28s111_3_3 : AnchorState := p28s111_3.child ![28,28,1] 3
def p28s111_5_0 : AnchorState := p28s111_5.child ![28,28,1] 0
def p28s111_5_2 : AnchorState := p28s111_5.child ![28,28,1] 2
def p28s111_7_0 : AnchorState := p28s111_7.child ![28,28,1] 0
def p28s111_9_1 : AnchorState := p28s111_9.child ![28,28,1] 1
end AstraSquares.Exact

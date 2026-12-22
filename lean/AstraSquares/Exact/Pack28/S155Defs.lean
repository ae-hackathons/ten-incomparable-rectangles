import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s155R : List Shape := [(1,1,24),(1,2,21),(1,3,20),(1,4,17),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,10,11)]
def p28s155 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s155R⟩
def p28s155_0 : AnchorState := p28s155.child ![28,28,1] 0
def p28s155_1 : AnchorState := p28s155.child ![28,28,1] 1
def p28s155_2 : AnchorState := p28s155.child ![28,28,1] 2
def p28s155_3 : AnchorState := p28s155.child ![28,28,1] 3
def p28s155_4 : AnchorState := p28s155.child ![28,28,1] 4
def p28s155_5 : AnchorState := p28s155.child ![28,28,1] 5
def p28s155_6 : AnchorState := p28s155.child ![28,28,1] 6
def p28s155_7 : AnchorState := p28s155.child ![28,28,1] 7
def p28s155_8 : AnchorState := p28s155.child ![28,28,1] 8
def p28s155_9 : AnchorState := p28s155.child ![28,28,1] 9
def p28s155_10 : AnchorState := p28s155.child ![28,28,1] 10
def p28s155_11 : AnchorState := p28s155.child ![28,28,1] 11
def p28s155_12 : AnchorState := p28s155.child ![28,28,1] 12
def p28s155_13 : AnchorState := p28s155.child ![28,28,1] 13
def p28s155_14 : AnchorState := p28s155.child ![28,28,1] 14
def p28s155_15 : AnchorState := p28s155.child ![28,28,1] 15
def p28s155_16 : AnchorState := p28s155.child ![28,28,1] 16
def p28s155_17 : AnchorState := p28s155.child ![28,28,1] 17
def p28s155_18 : AnchorState := p28s155.child ![28,28,1] 18
def p28s155_19 : AnchorState := p28s155.child ![28,28,1] 19
def p28s155_0_2 : AnchorState := p28s155_0.child ![28,28,1] 2
def p28s155_1_1 : AnchorState := p28s155_1.child ![28,28,1] 1
def p28s155_1_3 : AnchorState := p28s155_1.child ![28,28,1] 3
def p28s155_1_5 : AnchorState := p28s155_1.child ![28,28,1] 5
def p28s155_1_7 : AnchorState := p28s155_1.child ![28,28,1] 7
def p28s155_1_9 : AnchorState := p28s155_1.child ![28,28,1] 9
def p28s155_1_11 : AnchorState := p28s155_1.child ![28,28,1] 11
def p28s155_2_5 : AnchorState := p28s155_2.child ![28,28,1] 5
def p28s155_3_1 : AnchorState := p28s155_3.child ![28,28,1] 1
def p28s155_3_3 : AnchorState := p28s155_3.child ![28,28,1] 3
def p28s155_3_7 : AnchorState := p28s155_3.child ![28,28,1] 7
def p28s155_3_9 : AnchorState := p28s155_3.child ![28,28,1] 9
def p28s155_5_1 : AnchorState := p28s155_5.child ![28,28,1] 1
def p28s155_5_3 : AnchorState := p28s155_5.child ![28,28,1] 3
def p28s155_5_5 : AnchorState := p28s155_5.child ![28,28,1] 5
def p28s155_7_0 : AnchorState := p28s155_7.child ![28,28,1] 0
def p28s155_7_1 : AnchorState := p28s155_7.child ![28,28,1] 1
def p28s155_7_5 : AnchorState := p28s155_7.child ![28,28,1] 5
def p28s155_9_0 : AnchorState := p28s155_9.child ![28,28,1] 0
def p28s155_9_2 : AnchorState := p28s155_9.child ![28,28,1] 2
def p28s155_11_0 : AnchorState := p28s155_11.child ![28,28,1] 0
def p28s155_11_2 : AnchorState := p28s155_11.child ![28,28,1] 2
def p28s155_13_0 : AnchorState := p28s155_13.child ![28,28,1] 0
def p28s155_13_1 : AnchorState := p28s155_13.child ![28,28,1] 1
end AstraSquares.Exact

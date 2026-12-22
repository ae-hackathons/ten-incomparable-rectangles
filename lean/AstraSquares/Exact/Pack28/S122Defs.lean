import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s122R : List Shape := [(1,1,25),(1,2,24),(1,3,22),(1,4,20),(1,5,19),(1,6,14),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s122 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s122R⟩
def p28s122_0 : AnchorState := p28s122.child ![28,28,1] 0
def p28s122_1 : AnchorState := p28s122.child ![28,28,1] 1
def p28s122_2 : AnchorState := p28s122.child ![28,28,1] 2
def p28s122_3 : AnchorState := p28s122.child ![28,28,1] 3
def p28s122_4 : AnchorState := p28s122.child ![28,28,1] 4
def p28s122_5 : AnchorState := p28s122.child ![28,28,1] 5
def p28s122_6 : AnchorState := p28s122.child ![28,28,1] 6
def p28s122_7 : AnchorState := p28s122.child ![28,28,1] 7
def p28s122_9 : AnchorState := p28s122.child ![28,28,1] 9
def p28s122_10 : AnchorState := p28s122.child ![28,28,1] 10
def p28s122_11 : AnchorState := p28s122.child ![28,28,1] 11
def p28s122_12 : AnchorState := p28s122.child ![28,28,1] 12
def p28s122_13 : AnchorState := p28s122.child ![28,28,1] 13
def p28s122_14 : AnchorState := p28s122.child ![28,28,1] 14
def p28s122_15 : AnchorState := p28s122.child ![28,28,1] 15
def p28s122_16 : AnchorState := p28s122.child ![28,28,1] 16
def p28s122_17 : AnchorState := p28s122.child ![28,28,1] 17
def p28s122_18 : AnchorState := p28s122.child ![28,28,1] 18
def p28s122_0_1 : AnchorState := p28s122_0.child ![28,28,1] 1
def p28s122_1_1 : AnchorState := p28s122_1.child ![28,28,1] 1
def p28s122_1_3 : AnchorState := p28s122_1.child ![28,28,1] 3
def p28s122_1_7 : AnchorState := p28s122_1.child ![28,28,1] 7
def p28s122_2_2 : AnchorState := p28s122_2.child ![28,28,1] 2
def p28s122_3_1 : AnchorState := p28s122_3.child ![28,28,1] 1
def p28s122_3_3 : AnchorState := p28s122_3.child ![28,28,1] 3
def p28s122_3_5 : AnchorState := p28s122_3.child ![28,28,1] 5
def p28s122_4_4 : AnchorState := p28s122_4.child ![28,28,1] 4
def p28s122_5_0 : AnchorState := p28s122_5.child ![28,28,1] 0
def p28s122_5_1 : AnchorState := p28s122_5.child ![28,28,1] 1
def p28s122_5_3 : AnchorState := p28s122_5.child ![28,28,1] 3
def p28s122_7_1 : AnchorState := p28s122_7.child ![28,28,1] 1
def p28s122_7_2 : AnchorState := p28s122_7.child ![28,28,1] 2
def p28s122_9_0 : AnchorState := p28s122_9.child ![28,28,1] 0
def p28s122_11_2 : AnchorState := p28s122_11.child ![28,28,1] 2
end AstraSquares.Exact

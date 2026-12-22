import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s133R : List Shape := [(1,1,25),(1,2,22),(1,3,21),(1,4,20),(1,5,18),(1,6,16),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s133 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s133R⟩
def p28s133_0 : AnchorState := p28s133.child ![28,28,1] 0
def p28s133_1 : AnchorState := p28s133.child ![28,28,1] 1
def p28s133_2 : AnchorState := p28s133.child ![28,28,1] 2
def p28s133_3 : AnchorState := p28s133.child ![28,28,1] 3
def p28s133_4 : AnchorState := p28s133.child ![28,28,1] 4
def p28s133_5 : AnchorState := p28s133.child ![28,28,1] 5
def p28s133_6 : AnchorState := p28s133.child ![28,28,1] 6
def p28s133_7 : AnchorState := p28s133.child ![28,28,1] 7
def p28s133_8 : AnchorState := p28s133.child ![28,28,1] 8
def p28s133_9 : AnchorState := p28s133.child ![28,28,1] 9
def p28s133_10 : AnchorState := p28s133.child ![28,28,1] 10
def p28s133_11 : AnchorState := p28s133.child ![28,28,1] 11
def p28s133_12 : AnchorState := p28s133.child ![28,28,1] 12
def p28s133_13 : AnchorState := p28s133.child ![28,28,1] 13
def p28s133_14 : AnchorState := p28s133.child ![28,28,1] 14
def p28s133_15 : AnchorState := p28s133.child ![28,28,1] 15
def p28s133_16 : AnchorState := p28s133.child ![28,28,1] 16
def p28s133_17 : AnchorState := p28s133.child ![28,28,1] 17
def p28s133_18 : AnchorState := p28s133.child ![28,28,1] 18
def p28s133_0_1 : AnchorState := p28s133_0.child ![28,28,1] 1
def p28s133_1_1 : AnchorState := p28s133_1.child ![28,28,1] 1
def p28s133_1_3 : AnchorState := p28s133_1.child ![28,28,1] 3
def p28s133_1_5 : AnchorState := p28s133_1.child ![28,28,1] 5
def p28s133_1_7 : AnchorState := p28s133_1.child ![28,28,1] 7
def p28s133_2_4 : AnchorState := p28s133_2.child ![28,28,1] 4
def p28s133_3_1 : AnchorState := p28s133_3.child ![28,28,1] 1
def p28s133_3_3 : AnchorState := p28s133_3.child ![28,28,1] 3
def p28s133_3_5 : AnchorState := p28s133_3.child ![28,28,1] 5
def p28s133_3_7 : AnchorState := p28s133_3.child ![28,28,1] 7
def p28s133_5_0 : AnchorState := p28s133_5.child ![28,28,1] 0
def p28s133_5_1 : AnchorState := p28s133_5.child ![28,28,1] 1
def p28s133_5_3 : AnchorState := p28s133_5.child ![28,28,1] 3
def p28s133_7_0 : AnchorState := p28s133_7.child ![28,28,1] 0
def p28s133_7_2 : AnchorState := p28s133_7.child ![28,28,1] 2
def p28s133_9_0 : AnchorState := p28s133_9.child ![28,28,1] 0
def p28s133_9_2 : AnchorState := p28s133_9.child ![28,28,1] 2
def p28s133_11_1 : AnchorState := p28s133_11.child ![28,28,1] 1
end AstraSquares.Exact

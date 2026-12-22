import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p27s5R : List Shape := [(1,1,24),(1,2,19),(1,3,18),(1,4,17),(1,5,15),(1,6,14),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p27s5 : AnchorState := ⟨2^(27*27)-1, anchorPieces ![27,27,1] p27s5R⟩
def p27s5_0 : AnchorState := p27s5.child ![27,27,1] 0
def p27s5_1 : AnchorState := p27s5.child ![27,27,1] 1
def p27s5_2 : AnchorState := p27s5.child ![27,27,1] 2
def p27s5_3 : AnchorState := p27s5.child ![27,27,1] 3
def p27s5_4 : AnchorState := p27s5.child ![27,27,1] 4
def p27s5_5 : AnchorState := p27s5.child ![27,27,1] 5
def p27s5_6 : AnchorState := p27s5.child ![27,27,1] 6
def p27s5_7 : AnchorState := p27s5.child ![27,27,1] 7
def p27s5_8 : AnchorState := p27s5.child ![27,27,1] 8
def p27s5_9 : AnchorState := p27s5.child ![27,27,1] 9
def p27s5_10 : AnchorState := p27s5.child ![27,27,1] 10
def p27s5_11 : AnchorState := p27s5.child ![27,27,1] 11
def p27s5_12 : AnchorState := p27s5.child ![27,27,1] 12
def p27s5_13 : AnchorState := p27s5.child ![27,27,1] 13
def p27s5_14 : AnchorState := p27s5.child ![27,27,1] 14
def p27s5_15 : AnchorState := p27s5.child ![27,27,1] 15
def p27s5_16 : AnchorState := p27s5.child ![27,27,1] 16
def p27s5_17 : AnchorState := p27s5.child ![27,27,1] 17
def p27s5_18 : AnchorState := p27s5.child ![27,27,1] 18
def p27s5_0_1 : AnchorState := p27s5_0.child ![27,27,1] 1
def p27s5_1_1 : AnchorState := p27s5_1.child ![27,27,1] 1
def p27s5_1_3 : AnchorState := p27s5_1.child ![27,27,1] 3
def p27s5_1_5 : AnchorState := p27s5_1.child ![27,27,1] 5
def p27s5_3_1 : AnchorState := p27s5_3.child ![27,27,1] 1
def p27s5_5_0 : AnchorState := p27s5_5.child ![27,27,1] 0
def p27s5_5_1 : AnchorState := p27s5_5.child ![27,27,1] 1
def p27s5_7_0 : AnchorState := p27s5_7.child ![27,27,1] 0
end AstraSquares.Exact

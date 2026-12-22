import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p27s4R : List Shape := [(1,1,24),(1,2,21),(1,3,18),(1,4,16),(1,5,15),(1,6,14),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p27s4 : AnchorState := ⟨2^(27*27)-1, anchorPieces ![27,27,1] p27s4R⟩
def p27s4_0 : AnchorState := p27s4.child ![27,27,1] 0
def p27s4_1 : AnchorState := p27s4.child ![27,27,1] 1
def p27s4_2 : AnchorState := p27s4.child ![27,27,1] 2
def p27s4_3 : AnchorState := p27s4.child ![27,27,1] 3
def p27s4_4 : AnchorState := p27s4.child ![27,27,1] 4
def p27s4_5 : AnchorState := p27s4.child ![27,27,1] 5
def p27s4_6 : AnchorState := p27s4.child ![27,27,1] 6
def p27s4_7 : AnchorState := p27s4.child ![27,27,1] 7
def p27s4_8 : AnchorState := p27s4.child ![27,27,1] 8
def p27s4_9 : AnchorState := p27s4.child ![27,27,1] 9
def p27s4_10 : AnchorState := p27s4.child ![27,27,1] 10
def p27s4_11 : AnchorState := p27s4.child ![27,27,1] 11
def p27s4_12 : AnchorState := p27s4.child ![27,27,1] 12
def p27s4_13 : AnchorState := p27s4.child ![27,27,1] 13
def p27s4_14 : AnchorState := p27s4.child ![27,27,1] 14
def p27s4_15 : AnchorState := p27s4.child ![27,27,1] 15
def p27s4_16 : AnchorState := p27s4.child ![27,27,1] 16
def p27s4_17 : AnchorState := p27s4.child ![27,27,1] 17
def p27s4_18 : AnchorState := p27s4.child ![27,27,1] 18
def p27s4_0_1 : AnchorState := p27s4_0.child ![27,27,1] 1
def p27s4_1_1 : AnchorState := p27s4_1.child ![27,27,1] 1
def p27s4_1_3 : AnchorState := p27s4_1.child ![27,27,1] 3
def p27s4_1_7 : AnchorState := p27s4_1.child ![27,27,1] 7
def p27s4_3_1 : AnchorState := p27s4_3.child ![27,27,1] 1
def p27s4_3_3 : AnchorState := p27s4_3.child ![27,27,1] 3
def p27s4_5_0 : AnchorState := p27s4_5.child ![27,27,1] 0
def p27s4_5_1 : AnchorState := p27s4_5.child ![27,27,1] 1
def p27s4_5_3 : AnchorState := p27s4_5.child ![27,27,1] 3
def p27s4_9_0 : AnchorState := p27s4_9.child ![27,27,1] 0
end AstraSquares.Exact

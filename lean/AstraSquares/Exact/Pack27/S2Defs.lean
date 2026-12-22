import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p27s2R : List Shape := [(1,1,26),(1,2,20),(1,3,18),(1,4,16),(1,5,15),(1,6,14),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p27s2 : AnchorState := ⟨2^(27*27)-1, anchorPieces ![27,27,1] p27s2R⟩
def p27s2_1 : AnchorState := p27s2.child ![27,27,1] 1
def p27s2_3 : AnchorState := p27s2.child ![27,27,1] 3
def p27s2_5 : AnchorState := p27s2.child ![27,27,1] 5
def p27s2_6 : AnchorState := p27s2.child ![27,27,1] 6
def p27s2_7 : AnchorState := p27s2.child ![27,27,1] 7
def p27s2_8 : AnchorState := p27s2.child ![27,27,1] 8
def p27s2_9 : AnchorState := p27s2.child ![27,27,1] 9
def p27s2_10 : AnchorState := p27s2.child ![27,27,1] 10
def p27s2_11 : AnchorState := p27s2.child ![27,27,1] 11
def p27s2_12 : AnchorState := p27s2.child ![27,27,1] 12
def p27s2_13 : AnchorState := p27s2.child ![27,27,1] 13
def p27s2_14 : AnchorState := p27s2.child ![27,27,1] 14
def p27s2_15 : AnchorState := p27s2.child ![27,27,1] 15
def p27s2_16 : AnchorState := p27s2.child ![27,27,1] 16
def p27s2_17 : AnchorState := p27s2.child ![27,27,1] 17
def p27s2_18 : AnchorState := p27s2.child ![27,27,1] 18
def p27s2_1_1 : AnchorState := p27s2_1.child ![27,27,1] 1
def p27s2_1_3 : AnchorState := p27s2_1.child ![27,27,1] 3
def p27s2_3_0 : AnchorState := p27s2_3.child ![27,27,1] 0
def p27s2_3_2 : AnchorState := p27s2_3.child ![27,27,1] 2
def p27s2_5_0 : AnchorState := p27s2_5.child ![27,27,1] 0
def p27s2_5_2 : AnchorState := p27s2_5.child ![27,27,1] 2
end AstraSquares.Exact

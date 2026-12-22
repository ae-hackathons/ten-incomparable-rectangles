import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p27s3R : List Shape := [(1,1,25),(1,2,22),(1,3,17),(1,4,16),(1,5,15),(1,6,14),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p27s3 : AnchorState := ⟨2^(27*27)-1, anchorPieces ![27,27,1] p27s3R⟩
def p27s3_0 : AnchorState := p27s3.child ![27,27,1] 0
def p27s3_1 : AnchorState := p27s3.child ![27,27,1] 1
def p27s3_2 : AnchorState := p27s3.child ![27,27,1] 2
def p27s3_3 : AnchorState := p27s3.child ![27,27,1] 3
def p27s3_4 : AnchorState := p27s3.child ![27,27,1] 4
def p27s3_5 : AnchorState := p27s3.child ![27,27,1] 5
def p27s3_6 : AnchorState := p27s3.child ![27,27,1] 6
def p27s3_7 : AnchorState := p27s3.child ![27,27,1] 7
def p27s3_8 : AnchorState := p27s3.child ![27,27,1] 8
def p27s3_9 : AnchorState := p27s3.child ![27,27,1] 9
def p27s3_11 : AnchorState := p27s3.child ![27,27,1] 11
def p27s3_12 : AnchorState := p27s3.child ![27,27,1] 12
def p27s3_13 : AnchorState := p27s3.child ![27,27,1] 13
def p27s3_14 : AnchorState := p27s3.child ![27,27,1] 14
def p27s3_15 : AnchorState := p27s3.child ![27,27,1] 15
def p27s3_16 : AnchorState := p27s3.child ![27,27,1] 16
def p27s3_17 : AnchorState := p27s3.child ![27,27,1] 17
def p27s3_18 : AnchorState := p27s3.child ![27,27,1] 18
def p27s3_0_0 : AnchorState := p27s3_0.child ![27,27,1] 0
def p27s3_1_1 : AnchorState := p27s3_1.child ![27,27,1] 1
def p27s3_1_3 : AnchorState := p27s3_1.child ![27,27,1] 3
def p27s3_1_5 : AnchorState := p27s3_1.child ![27,27,1] 5
def p27s3_2_3 : AnchorState := p27s3_2.child ![27,27,1] 3
def p27s3_3_0 : AnchorState := p27s3_3.child ![27,27,1] 0
def p27s3_3_1 : AnchorState := p27s3_3.child ![27,27,1] 1
def p27s3_3_3 : AnchorState := p27s3_3.child ![27,27,1] 3
def p27s3_5_0 : AnchorState := p27s3_5.child ![27,27,1] 0
def p27s3_5_2 : AnchorState := p27s3_5.child ![27,27,1] 2
def p27s3_7_0 : AnchorState := p27s3_7.child ![27,27,1] 0
def p27s3_9_1 : AnchorState := p27s3_9.child ![27,27,1] 1
end AstraSquares.Exact

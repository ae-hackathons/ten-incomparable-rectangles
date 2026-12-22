import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s101R : List Shape := [(1,1,26),(1,2,24),(1,3,22),(1,4,21),(1,5,18),(1,6,14),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s101 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s101R⟩
def p28s101_0 : AnchorState := p28s101.child ![28,28,1] 0
def p28s101_1 : AnchorState := p28s101.child ![28,28,1] 1
def p28s101_2 : AnchorState := p28s101.child ![28,28,1] 2
def p28s101_3 : AnchorState := p28s101.child ![28,28,1] 3
def p28s101_5 : AnchorState := p28s101.child ![28,28,1] 5
def p28s101_7 : AnchorState := p28s101.child ![28,28,1] 7
def p28s101_8 : AnchorState := p28s101.child ![28,28,1] 8
def p28s101_9 : AnchorState := p28s101.child ![28,28,1] 9
def p28s101_10 : AnchorState := p28s101.child ![28,28,1] 10
def p28s101_11 : AnchorState := p28s101.child ![28,28,1] 11
def p28s101_12 : AnchorState := p28s101.child ![28,28,1] 12
def p28s101_13 : AnchorState := p28s101.child ![28,28,1] 13
def p28s101_14 : AnchorState := p28s101.child ![28,28,1] 14
def p28s101_15 : AnchorState := p28s101.child ![28,28,1] 15
def p28s101_16 : AnchorState := p28s101.child ![28,28,1] 16
def p28s101_17 : AnchorState := p28s101.child ![28,28,1] 17
def p28s101_18 : AnchorState := p28s101.child ![28,28,1] 18
def p28s101_0_0 : AnchorState := p28s101_0.child ![28,28,1] 0
def p28s101_1_1 : AnchorState := p28s101_1.child ![28,28,1] 1
def p28s101_1_3 : AnchorState := p28s101_1.child ![28,28,1] 3
def p28s101_2_2 : AnchorState := p28s101_2.child ![28,28,1] 2
def p28s101_3_0 : AnchorState := p28s101_3.child ![28,28,1] 0
def p28s101_3_1 : AnchorState := p28s101_3.child ![28,28,1] 1
def p28s101_3_3 : AnchorState := p28s101_3.child ![28,28,1] 3
def p28s101_3_5 : AnchorState := p28s101_3.child ![28,28,1] 5
def p28s101_5_0 : AnchorState := p28s101_5.child ![28,28,1] 0
def p28s101_5_2 : AnchorState := p28s101_5.child ![28,28,1] 2
def p28s101_7_1 : AnchorState := p28s101_7.child ![28,28,1] 1
def p28s101_7_2 : AnchorState := p28s101_7.child ![28,28,1] 2
end AstraSquares.Exact

import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s80R : List Shape := [(1,1,27),(1,2,23),(1,3,21),(1,4,20),(1,5,17),(1,6,15),(1,7,14),(1,8,12),(1,9,11),(1,10,10)]
def p28s80 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s80R⟩
def p28s80_1 : AnchorState := p28s80.child ![28,28,1] 1
def p28s80_3 : AnchorState := p28s80.child ![28,28,1] 3
def p28s80_4 : AnchorState := p28s80.child ![28,28,1] 4
def p28s80_5 : AnchorState := p28s80.child ![28,28,1] 5
def p28s80_6 : AnchorState := p28s80.child ![28,28,1] 6
def p28s80_7 : AnchorState := p28s80.child ![28,28,1] 7
def p28s80_8 : AnchorState := p28s80.child ![28,28,1] 8
def p28s80_9 : AnchorState := p28s80.child ![28,28,1] 9
def p28s80_10 : AnchorState := p28s80.child ![28,28,1] 10
def p28s80_11 : AnchorState := p28s80.child ![28,28,1] 11
def p28s80_12 : AnchorState := p28s80.child ![28,28,1] 12
def p28s80_13 : AnchorState := p28s80.child ![28,28,1] 13
def p28s80_14 : AnchorState := p28s80.child ![28,28,1] 14
def p28s80_15 : AnchorState := p28s80.child ![28,28,1] 15
def p28s80_16 : AnchorState := p28s80.child ![28,28,1] 16
def p28s80_17 : AnchorState := p28s80.child ![28,28,1] 17
def p28s80_18 : AnchorState := p28s80.child ![28,28,1] 18
def p28s80_1_1 : AnchorState := p28s80_1.child ![28,28,1] 1
def p28s80_1_3 : AnchorState := p28s80_1.child ![28,28,1] 3
def p28s80_1_5 : AnchorState := p28s80_1.child ![28,28,1] 5
def p28s80_3_0 : AnchorState := p28s80_3.child ![28,28,1] 0
def p28s80_3_2 : AnchorState := p28s80_3.child ![28,28,1] 2
def p28s80_5_0 : AnchorState := p28s80_5.child ![28,28,1] 0
def p28s80_5_2 : AnchorState := p28s80_5.child ![28,28,1] 2
def p28s80_7_0 : AnchorState := p28s80_7.child ![28,28,1] 0
end AstraSquares.Exact

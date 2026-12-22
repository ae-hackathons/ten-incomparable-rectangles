import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s123R : List Shape := [(1,1,25),(1,2,24),(1,3,21),(1,4,20),(1,5,17),(1,6,15),(1,7,14),(1,8,12),(1,9,11),(1,10,10)]
def p28s123 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s123R⟩
def p28s123_0 : AnchorState := p28s123.child ![28,28,1] 0
def p28s123_1 : AnchorState := p28s123.child ![28,28,1] 1
def p28s123_2 : AnchorState := p28s123.child ![28,28,1] 2
def p28s123_3 : AnchorState := p28s123.child ![28,28,1] 3
def p28s123_4 : AnchorState := p28s123.child ![28,28,1] 4
def p28s123_5 : AnchorState := p28s123.child ![28,28,1] 5
def p28s123_6 : AnchorState := p28s123.child ![28,28,1] 6
def p28s123_7 : AnchorState := p28s123.child ![28,28,1] 7
def p28s123_9 : AnchorState := p28s123.child ![28,28,1] 9
def p28s123_10 : AnchorState := p28s123.child ![28,28,1] 10
def p28s123_11 : AnchorState := p28s123.child ![28,28,1] 11
def p28s123_12 : AnchorState := p28s123.child ![28,28,1] 12
def p28s123_13 : AnchorState := p28s123.child ![28,28,1] 13
def p28s123_14 : AnchorState := p28s123.child ![28,28,1] 14
def p28s123_15 : AnchorState := p28s123.child ![28,28,1] 15
def p28s123_16 : AnchorState := p28s123.child ![28,28,1] 16
def p28s123_17 : AnchorState := p28s123.child ![28,28,1] 17
def p28s123_18 : AnchorState := p28s123.child ![28,28,1] 18
def p28s123_0_1 : AnchorState := p28s123_0.child ![28,28,1] 1
def p28s123_1_1 : AnchorState := p28s123_1.child ![28,28,1] 1
def p28s123_1_3 : AnchorState := p28s123_1.child ![28,28,1] 3
def p28s123_2_2 : AnchorState := p28s123_2.child ![28,28,1] 2
def p28s123_3_1 : AnchorState := p28s123_3.child ![28,28,1] 1
def p28s123_3_3 : AnchorState := p28s123_3.child ![28,28,1] 3
def p28s123_5_0 : AnchorState := p28s123_5.child ![28,28,1] 0
def p28s123_5_1 : AnchorState := p28s123_5.child ![28,28,1] 1
def p28s123_5_3 : AnchorState := p28s123_5.child ![28,28,1] 3
def p28s123_7_1 : AnchorState := p28s123_7.child ![28,28,1] 1
end AstraSquares.Exact

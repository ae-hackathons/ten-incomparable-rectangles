import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s24R : List Shape := [(1,1,28),(1,2,25),(1,3,21),(1,4,20),(1,5,16),(1,6,15),(1,7,14),(1,8,12),(1,9,11),(1,10,10)]
def p28s24 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s24R⟩
def p28s24_0 : AnchorState := p28s24.child ![28,28,1] 0
def p28s24_1 : AnchorState := p28s24.child ![28,28,1] 1
def p28s24_3 : AnchorState := p28s24.child ![28,28,1] 3
def p28s24_4 : AnchorState := p28s24.child ![28,28,1] 4
def p28s24_5 : AnchorState := p28s24.child ![28,28,1] 5
def p28s24_7 : AnchorState := p28s24.child ![28,28,1] 7
def p28s24_9 : AnchorState := p28s24.child ![28,28,1] 9
def p28s24_10 : AnchorState := p28s24.child ![28,28,1] 10
def p28s24_11 : AnchorState := p28s24.child ![28,28,1] 11
def p28s24_12 : AnchorState := p28s24.child ![28,28,1] 12
def p28s24_13 : AnchorState := p28s24.child ![28,28,1] 13
def p28s24_14 : AnchorState := p28s24.child ![28,28,1] 14
def p28s24_15 : AnchorState := p28s24.child ![28,28,1] 15
def p28s24_16 : AnchorState := p28s24.child ![28,28,1] 16
def p28s24_17 : AnchorState := p28s24.child ![28,28,1] 17
def p28s24_18 : AnchorState := p28s24.child ![28,28,1] 18
def p28s24_0_1 : AnchorState := p28s24_0.child ![28,28,1] 1
def p28s24_0_3 : AnchorState := p28s24_0.child ![28,28,1] 3
def p28s24_0_5 : AnchorState := p28s24_0.child ![28,28,1] 5
def p28s24_0_7 : AnchorState := p28s24_0.child ![28,28,1] 7
def p28s24_1_1 : AnchorState := p28s24_1.child ![28,28,1] 1
def p28s24_1_3 : AnchorState := p28s24_1.child ![28,28,1] 3
def p28s24_3_0 : AnchorState := p28s24_3.child ![28,28,1] 0
def p28s24_3_2 : AnchorState := p28s24_3.child ![28,28,1] 2
def p28s24_5_0 : AnchorState := p28s24_5.child ![28,28,1] 0
def p28s24_5_2 : AnchorState := p28s24_5.child ![28,28,1] 2
end AstraSquares.Exact

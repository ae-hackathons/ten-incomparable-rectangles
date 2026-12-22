import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s88R : List Shape := [(1,1,27),(1,2,21),(1,3,19),(1,4,17),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,10,11)]
def p28s88 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s88R⟩
def p28s88_1 : AnchorState := p28s88.child ![28,28,1] 1
def p28s88_3 : AnchorState := p28s88.child ![28,28,1] 3
def p28s88_4 : AnchorState := p28s88.child ![28,28,1] 4
def p28s88_5 : AnchorState := p28s88.child ![28,28,1] 5
def p28s88_6 : AnchorState := p28s88.child ![28,28,1] 6
def p28s88_7 : AnchorState := p28s88.child ![28,28,1] 7
def p28s88_8 : AnchorState := p28s88.child ![28,28,1] 8
def p28s88_9 : AnchorState := p28s88.child ![28,28,1] 9
def p28s88_10 : AnchorState := p28s88.child ![28,28,1] 10
def p28s88_11 : AnchorState := p28s88.child ![28,28,1] 11
def p28s88_12 : AnchorState := p28s88.child ![28,28,1] 12
def p28s88_13 : AnchorState := p28s88.child ![28,28,1] 13
def p28s88_14 : AnchorState := p28s88.child ![28,28,1] 14
def p28s88_15 : AnchorState := p28s88.child ![28,28,1] 15
def p28s88_16 : AnchorState := p28s88.child ![28,28,1] 16
def p28s88_17 : AnchorState := p28s88.child ![28,28,1] 17
def p28s88_18 : AnchorState := p28s88.child ![28,28,1] 18
def p28s88_19 : AnchorState := p28s88.child ![28,28,1] 19
def p28s88_1_1 : AnchorState := p28s88_1.child ![28,28,1] 1
def p28s88_1_3 : AnchorState := p28s88_1.child ![28,28,1] 3
def p28s88_1_5 : AnchorState := p28s88_1.child ![28,28,1] 5
def p28s88_1_7 : AnchorState := p28s88_1.child ![28,28,1] 7
def p28s88_1_9 : AnchorState := p28s88_1.child ![28,28,1] 9
def p28s88_3_0 : AnchorState := p28s88_3.child ![28,28,1] 0
def p28s88_3_2 : AnchorState := p28s88_3.child ![28,28,1] 2
def p28s88_5_0 : AnchorState := p28s88_5.child ![28,28,1] 0
def p28s88_5_2 : AnchorState := p28s88_5.child ![28,28,1] 2
def p28s88_7_0 : AnchorState := p28s88_7.child ![28,28,1] 0
def p28s88_9_0 : AnchorState := p28s88_9.child ![28,28,1] 0
def p28s88_11_0 : AnchorState := p28s88_11.child ![28,28,1] 0
end AstraSquares.Exact

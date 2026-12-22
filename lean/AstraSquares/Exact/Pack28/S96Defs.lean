import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s96R : List Shape := [(1,1,26),(1,2,25),(1,3,21),(1,4,20),(1,5,19),(1,6,14),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s96 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s96R⟩
def p28s96_0 : AnchorState := p28s96.child ![28,28,1] 0
def p28s96_1 : AnchorState := p28s96.child ![28,28,1] 1
def p28s96_2 : AnchorState := p28s96.child ![28,28,1] 2
def p28s96_3 : AnchorState := p28s96.child ![28,28,1] 3
def p28s96_4 : AnchorState := p28s96.child ![28,28,1] 4
def p28s96_5 : AnchorState := p28s96.child ![28,28,1] 5
def p28s96_7 : AnchorState := p28s96.child ![28,28,1] 7
def p28s96_9 : AnchorState := p28s96.child ![28,28,1] 9
def p28s96_10 : AnchorState := p28s96.child ![28,28,1] 10
def p28s96_11 : AnchorState := p28s96.child ![28,28,1] 11
def p28s96_12 : AnchorState := p28s96.child ![28,28,1] 12
def p28s96_13 : AnchorState := p28s96.child ![28,28,1] 13
def p28s96_14 : AnchorState := p28s96.child ![28,28,1] 14
def p28s96_15 : AnchorState := p28s96.child ![28,28,1] 15
def p28s96_16 : AnchorState := p28s96.child ![28,28,1] 16
def p28s96_17 : AnchorState := p28s96.child ![28,28,1] 17
def p28s96_18 : AnchorState := p28s96.child ![28,28,1] 18
def p28s96_0_0 : AnchorState := p28s96_0.child ![28,28,1] 0
def p28s96_1_1 : AnchorState := p28s96_1.child ![28,28,1] 1
def p28s96_1_3 : AnchorState := p28s96_1.child ![28,28,1] 3
def p28s96_1_5 : AnchorState := p28s96_1.child ![28,28,1] 5
def p28s96_2_1 : AnchorState := p28s96_2.child ![28,28,1] 1
def p28s96_3_0 : AnchorState := p28s96_3.child ![28,28,1] 0
def p28s96_3_1 : AnchorState := p28s96_3.child ![28,28,1] 1
def p28s96_3_3 : AnchorState := p28s96_3.child ![28,28,1] 3
def p28s96_3_5 : AnchorState := p28s96_3.child ![28,28,1] 5
def p28s96_5_0 : AnchorState := p28s96_5.child ![28,28,1] 0
def p28s96_5_1 : AnchorState := p28s96_5.child ![28,28,1] 1
def p28s96_5_2 : AnchorState := p28s96_5.child ![28,28,1] 2
def p28s96_7_0 : AnchorState := p28s96_7.child ![28,28,1] 0
def p28s96_7_1 : AnchorState := p28s96_7.child ![28,28,1] 1
end AstraSquares.Exact

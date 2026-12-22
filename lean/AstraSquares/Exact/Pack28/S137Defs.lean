import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s137R : List Shape := [(1,1,25),(1,2,22),(1,3,19),(1,4,17),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,10,11)]
def p28s137 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s137R⟩
def p28s137_0 : AnchorState := p28s137.child ![28,28,1] 0
def p28s137_1 : AnchorState := p28s137.child ![28,28,1] 1
def p28s137_2 : AnchorState := p28s137.child ![28,28,1] 2
def p28s137_3 : AnchorState := p28s137.child ![28,28,1] 3
def p28s137_4 : AnchorState := p28s137.child ![28,28,1] 4
def p28s137_5 : AnchorState := p28s137.child ![28,28,1] 5
def p28s137_6 : AnchorState := p28s137.child ![28,28,1] 6
def p28s137_7 : AnchorState := p28s137.child ![28,28,1] 7
def p28s137_8 : AnchorState := p28s137.child ![28,28,1] 8
def p28s137_9 : AnchorState := p28s137.child ![28,28,1] 9
def p28s137_10 : AnchorState := p28s137.child ![28,28,1] 10
def p28s137_11 : AnchorState := p28s137.child ![28,28,1] 11
def p28s137_12 : AnchorState := p28s137.child ![28,28,1] 12
def p28s137_13 : AnchorState := p28s137.child ![28,28,1] 13
def p28s137_14 : AnchorState := p28s137.child ![28,28,1] 14
def p28s137_15 : AnchorState := p28s137.child ![28,28,1] 15
def p28s137_16 : AnchorState := p28s137.child ![28,28,1] 16
def p28s137_17 : AnchorState := p28s137.child ![28,28,1] 17
def p28s137_18 : AnchorState := p28s137.child ![28,28,1] 18
def p28s137_19 : AnchorState := p28s137.child ![28,28,1] 19
def p28s137_0_1 : AnchorState := p28s137_0.child ![28,28,1] 1
def p28s137_1_1 : AnchorState := p28s137_1.child ![28,28,1] 1
def p28s137_1_3 : AnchorState := p28s137_1.child ![28,28,1] 3
def p28s137_1_5 : AnchorState := p28s137_1.child ![28,28,1] 5
def p28s137_1_7 : AnchorState := p28s137_1.child ![28,28,1] 7
def p28s137_2_4 : AnchorState := p28s137_2.child ![28,28,1] 4
def p28s137_3_1 : AnchorState := p28s137_3.child ![28,28,1] 1
def p28s137_3_3 : AnchorState := p28s137_3.child ![28,28,1] 3
def p28s137_5_0 : AnchorState := p28s137_5.child ![28,28,1] 0
def p28s137_5_1 : AnchorState := p28s137_5.child ![28,28,1] 1
def p28s137_5_3 : AnchorState := p28s137_5.child ![28,28,1] 3
def p28s137_7_0 : AnchorState := p28s137_7.child ![28,28,1] 0
def p28s137_9_0 : AnchorState := p28s137_9.child ![28,28,1] 0
def p28s137_11_1 : AnchorState := p28s137_11.child ![28,28,1] 1
end AstraSquares.Exact

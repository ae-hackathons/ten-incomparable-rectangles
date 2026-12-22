import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s119R : List Shape := [(1,1,26),(1,2,20),(1,3,19),(1,4,18),(1,5,17),(1,6,16),(1,7,15),(1,8,13),(1,9,11),(1,10,10)]
def p28s119 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s119R⟩
def p28s119_0 : AnchorState := p28s119.child ![28,28,1] 0
def p28s119_1 : AnchorState := p28s119.child ![28,28,1] 1
def p28s119_2 : AnchorState := p28s119.child ![28,28,1] 2
def p28s119_3 : AnchorState := p28s119.child ![28,28,1] 3
def p28s119_4 : AnchorState := p28s119.child ![28,28,1] 4
def p28s119_5 : AnchorState := p28s119.child ![28,28,1] 5
def p28s119_6 : AnchorState := p28s119.child ![28,28,1] 6
def p28s119_7 : AnchorState := p28s119.child ![28,28,1] 7
def p28s119_8 : AnchorState := p28s119.child ![28,28,1] 8
def p28s119_9 : AnchorState := p28s119.child ![28,28,1] 9
def p28s119_10 : AnchorState := p28s119.child ![28,28,1] 10
def p28s119_11 : AnchorState := p28s119.child ![28,28,1] 11
def p28s119_12 : AnchorState := p28s119.child ![28,28,1] 12
def p28s119_13 : AnchorState := p28s119.child ![28,28,1] 13
def p28s119_14 : AnchorState := p28s119.child ![28,28,1] 14
def p28s119_15 : AnchorState := p28s119.child ![28,28,1] 15
def p28s119_16 : AnchorState := p28s119.child ![28,28,1] 16
def p28s119_17 : AnchorState := p28s119.child ![28,28,1] 17
def p28s119_18 : AnchorState := p28s119.child ![28,28,1] 18
def p28s119_0_0 : AnchorState := p28s119_0.child ![28,28,1] 0
def p28s119_1_1 : AnchorState := p28s119_1.child ![28,28,1] 1
def p28s119_1_3 : AnchorState := p28s119_1.child ![28,28,1] 3
def p28s119_1_5 : AnchorState := p28s119_1.child ![28,28,1] 5
def p28s119_1_11 : AnchorState := p28s119_1.child ![28,28,1] 11
def p28s119_3_0 : AnchorState := p28s119_3.child ![28,28,1] 0
def p28s119_3_1 : AnchorState := p28s119_3.child ![28,28,1] 1
def p28s119_5_0 : AnchorState := p28s119_5.child ![28,28,1] 0
def p28s119_5_6 : AnchorState := p28s119_5.child ![28,28,1] 6
def p28s119_7_0 : AnchorState := p28s119_7.child ![28,28,1] 0
def p28s119_9_4 : AnchorState := p28s119_9.child ![28,28,1] 4
end AstraSquares.Exact

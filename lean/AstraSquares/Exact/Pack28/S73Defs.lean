import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s73R : List Shape := [(1,1,27),(1,2,24),(1,3,22),(1,4,18),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,11),(1,10,10)]
def p28s73 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s73R⟩
def p28s73_1 : AnchorState := p28s73.child ![28,28,1] 1
def p28s73_2 : AnchorState := p28s73.child ![28,28,1] 2
def p28s73_3 : AnchorState := p28s73.child ![28,28,1] 3
def p28s73_5 : AnchorState := p28s73.child ![28,28,1] 5
def p28s73_6 : AnchorState := p28s73.child ![28,28,1] 6
def p28s73_7 : AnchorState := p28s73.child ![28,28,1] 7
def p28s73_9 : AnchorState := p28s73.child ![28,28,1] 9
def p28s73_10 : AnchorState := p28s73.child ![28,28,1] 10
def p28s73_11 : AnchorState := p28s73.child ![28,28,1] 11
def p28s73_13 : AnchorState := p28s73.child ![28,28,1] 13
def p28s73_14 : AnchorState := p28s73.child ![28,28,1] 14
def p28s73_15 : AnchorState := p28s73.child ![28,28,1] 15
def p28s73_16 : AnchorState := p28s73.child ![28,28,1] 16
def p28s73_17 : AnchorState := p28s73.child ![28,28,1] 17
def p28s73_18 : AnchorState := p28s73.child ![28,28,1] 18
def p28s73_1_1 : AnchorState := p28s73_1.child ![28,28,1] 1
def p28s73_1_3 : AnchorState := p28s73_1.child ![28,28,1] 3
def p28s73_1_7 : AnchorState := p28s73_1.child ![28,28,1] 7
def p28s73_3_0 : AnchorState := p28s73_3.child ![28,28,1] 0
def p28s73_3_2 : AnchorState := p28s73_3.child ![28,28,1] 2
def p28s73_5_0 : AnchorState := p28s73_5.child ![28,28,1] 0
def p28s73_5_2 : AnchorState := p28s73_5.child ![28,28,1] 2
def p28s73_9_0 : AnchorState := p28s73_9.child ![28,28,1] 0
end AstraSquares.Exact

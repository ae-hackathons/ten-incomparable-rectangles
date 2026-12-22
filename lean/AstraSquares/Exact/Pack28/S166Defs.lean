import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s166R : List Shape := [(1,1,22),(1,2,21),(1,3,19),(1,4,18),(1,5,17),(1,6,16),(1,7,14),(1,8,13),(1,9,12),(1,10,10)]
def p28s166 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s166R⟩
def p28s166_0 : AnchorState := p28s166.child ![28,28,1] 0
def p28s166_1 : AnchorState := p28s166.child ![28,28,1] 1
def p28s166_2 : AnchorState := p28s166.child ![28,28,1] 2
def p28s166_3 : AnchorState := p28s166.child ![28,28,1] 3
def p28s166_4 : AnchorState := p28s166.child ![28,28,1] 4
def p28s166_5 : AnchorState := p28s166.child ![28,28,1] 5
def p28s166_6 : AnchorState := p28s166.child ![28,28,1] 6
def p28s166_7 : AnchorState := p28s166.child ![28,28,1] 7
def p28s166_8 : AnchorState := p28s166.child ![28,28,1] 8
def p28s166_9 : AnchorState := p28s166.child ![28,28,1] 9
def p28s166_10 : AnchorState := p28s166.child ![28,28,1] 10
def p28s166_11 : AnchorState := p28s166.child ![28,28,1] 11
def p28s166_12 : AnchorState := p28s166.child ![28,28,1] 12
def p28s166_13 : AnchorState := p28s166.child ![28,28,1] 13
def p28s166_14 : AnchorState := p28s166.child ![28,28,1] 14
def p28s166_15 : AnchorState := p28s166.child ![28,28,1] 15
def p28s166_16 : AnchorState := p28s166.child ![28,28,1] 16
def p28s166_17 : AnchorState := p28s166.child ![28,28,1] 17
def p28s166_18 : AnchorState := p28s166.child ![28,28,1] 18
def p28s166_1_1 : AnchorState := p28s166_1.child ![28,28,1] 1
def p28s166_1_3 : AnchorState := p28s166_1.child ![28,28,1] 3
def p28s166_1_5 : AnchorState := p28s166_1.child ![28,28,1] 5
def p28s166_1_9 : AnchorState := p28s166_1.child ![28,28,1] 9
def p28s166_3_1 : AnchorState := p28s166_3.child ![28,28,1] 1
def p28s166_3_3 : AnchorState := p28s166_3.child ![28,28,1] 3
def p28s166_5_1 : AnchorState := p28s166_5.child ![28,28,1] 1
def p28s166_5_3 : AnchorState := p28s166_5.child ![28,28,1] 3
def p28s166_7_1 : AnchorState := p28s166_7.child ![28,28,1] 1
def p28s166_11_1 : AnchorState := p28s166_11.child ![28,28,1] 1
end AstraSquares.Exact

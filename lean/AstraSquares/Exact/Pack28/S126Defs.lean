import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s126R : List Shape := [(1,1,25),(1,2,24),(1,3,21),(1,4,17),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,10,10)]
def p28s126 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s126R⟩
def p28s126_0 : AnchorState := p28s126.child ![28,28,1] 0
def p28s126_1 : AnchorState := p28s126.child ![28,28,1] 1
def p28s126_2 : AnchorState := p28s126.child ![28,28,1] 2
def p28s126_3 : AnchorState := p28s126.child ![28,28,1] 3
def p28s126_4 : AnchorState := p28s126.child ![28,28,1] 4
def p28s126_5 : AnchorState := p28s126.child ![28,28,1] 5
def p28s126_6 : AnchorState := p28s126.child ![28,28,1] 6
def p28s126_7 : AnchorState := p28s126.child ![28,28,1] 7
def p28s126_9 : AnchorState := p28s126.child ![28,28,1] 9
def p28s126_10 : AnchorState := p28s126.child ![28,28,1] 10
def p28s126_11 : AnchorState := p28s126.child ![28,28,1] 11
def p28s126_12 : AnchorState := p28s126.child ![28,28,1] 12
def p28s126_13 : AnchorState := p28s126.child ![28,28,1] 13
def p28s126_14 : AnchorState := p28s126.child ![28,28,1] 14
def p28s126_15 : AnchorState := p28s126.child ![28,28,1] 15
def p28s126_16 : AnchorState := p28s126.child ![28,28,1] 16
def p28s126_17 : AnchorState := p28s126.child ![28,28,1] 17
def p28s126_18 : AnchorState := p28s126.child ![28,28,1] 18
def p28s126_0_1 : AnchorState := p28s126_0.child ![28,28,1] 1
def p28s126_1_1 : AnchorState := p28s126_1.child ![28,28,1] 1
def p28s126_1_3 : AnchorState := p28s126_1.child ![28,28,1] 3
def p28s126_2_2 : AnchorState := p28s126_2.child ![28,28,1] 2
def p28s126_3_1 : AnchorState := p28s126_3.child ![28,28,1] 1
def p28s126_3_3 : AnchorState := p28s126_3.child ![28,28,1] 3
def p28s126_5_0 : AnchorState := p28s126_5.child ![28,28,1] 0
def p28s126_5_1 : AnchorState := p28s126_5.child ![28,28,1] 1
def p28s126_5_3 : AnchorState := p28s126_5.child ![28,28,1] 3
def p28s126_7_1 : AnchorState := p28s126_7.child ![28,28,1] 1
end AstraSquares.Exact

import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s145R : List Shape := [(1,1,24),(1,2,23),(1,3,22),(1,4,17),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,10,10)]
def p28s145 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s145R⟩
def p28s145_0 : AnchorState := p28s145.child ![28,28,1] 0
def p28s145_1 : AnchorState := p28s145.child ![28,28,1] 1
def p28s145_2 : AnchorState := p28s145.child ![28,28,1] 2
def p28s145_3 : AnchorState := p28s145.child ![28,28,1] 3
def p28s145_4 : AnchorState := p28s145.child ![28,28,1] 4
def p28s145_5 : AnchorState := p28s145.child ![28,28,1] 5
def p28s145_6 : AnchorState := p28s145.child ![28,28,1] 6
def p28s145_7 : AnchorState := p28s145.child ![28,28,1] 7
def p28s145_8 : AnchorState := p28s145.child ![28,28,1] 8
def p28s145_9 : AnchorState := p28s145.child ![28,28,1] 9
def p28s145_10 : AnchorState := p28s145.child ![28,28,1] 10
def p28s145_11 : AnchorState := p28s145.child ![28,28,1] 11
def p28s145_13 : AnchorState := p28s145.child ![28,28,1] 13
def p28s145_14 : AnchorState := p28s145.child ![28,28,1] 14
def p28s145_15 : AnchorState := p28s145.child ![28,28,1] 15
def p28s145_16 : AnchorState := p28s145.child ![28,28,1] 16
def p28s145_17 : AnchorState := p28s145.child ![28,28,1] 17
def p28s145_18 : AnchorState := p28s145.child ![28,28,1] 18
def p28s145_0_2 : AnchorState := p28s145_0.child ![28,28,1] 2
def p28s145_1_1 : AnchorState := p28s145_1.child ![28,28,1] 1
def p28s145_1_3 : AnchorState := p28s145_1.child ![28,28,1] 3
def p28s145_1_5 : AnchorState := p28s145_1.child ![28,28,1] 5
def p28s145_1_7 : AnchorState := p28s145_1.child ![28,28,1] 7
def p28s145_2_3 : AnchorState := p28s145_2.child ![28,28,1] 3
def p28s145_3_1 : AnchorState := p28s145_3.child ![28,28,1] 1
def p28s145_3_3 : AnchorState := p28s145_3.child ![28,28,1] 3
def p28s145_4_4 : AnchorState := p28s145_4.child ![28,28,1] 4
def p28s145_5_1 : AnchorState := p28s145_5.child ![28,28,1] 1
def p28s145_5_3 : AnchorState := p28s145_5.child ![28,28,1] 3
def p28s145_7_0 : AnchorState := p28s145_7.child ![28,28,1] 0
def p28s145_7_1 : AnchorState := p28s145_7.child ![28,28,1] 1
def p28s145_9_0 : AnchorState := p28s145_9.child ![28,28,1] 0
def p28s145_9_1 : AnchorState := p28s145_9.child ![28,28,1] 1
def p28s145_11_2 : AnchorState := p28s145_11.child ![28,28,1] 2
end AstraSquares.Exact

import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s117R : List Shape := [(1,1,26),(1,2,22),(1,3,19),(1,4,18),(1,5,17),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,10,10)]
def p28s117 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s117R⟩
def p28s117_0 : AnchorState := p28s117.child ![28,28,1] 0
def p28s117_1 : AnchorState := p28s117.child ![28,28,1] 1
def p28s117_2 : AnchorState := p28s117.child ![28,28,1] 2
def p28s117_3 : AnchorState := p28s117.child ![28,28,1] 3
def p28s117_4 : AnchorState := p28s117.child ![28,28,1] 4
def p28s117_5 : AnchorState := p28s117.child ![28,28,1] 5
def p28s117_6 : AnchorState := p28s117.child ![28,28,1] 6
def p28s117_7 : AnchorState := p28s117.child ![28,28,1] 7
def p28s117_8 : AnchorState := p28s117.child ![28,28,1] 8
def p28s117_9 : AnchorState := p28s117.child ![28,28,1] 9
def p28s117_10 : AnchorState := p28s117.child ![28,28,1] 10
def p28s117_11 : AnchorState := p28s117.child ![28,28,1] 11
def p28s117_12 : AnchorState := p28s117.child ![28,28,1] 12
def p28s117_13 : AnchorState := p28s117.child ![28,28,1] 13
def p28s117_14 : AnchorState := p28s117.child ![28,28,1] 14
def p28s117_15 : AnchorState := p28s117.child ![28,28,1] 15
def p28s117_16 : AnchorState := p28s117.child ![28,28,1] 16
def p28s117_17 : AnchorState := p28s117.child ![28,28,1] 17
def p28s117_18 : AnchorState := p28s117.child ![28,28,1] 18
def p28s117_0_0 : AnchorState := p28s117_0.child ![28,28,1] 0
def p28s117_1_1 : AnchorState := p28s117_1.child ![28,28,1] 1
def p28s117_1_3 : AnchorState := p28s117_1.child ![28,28,1] 3
def p28s117_1_7 : AnchorState := p28s117_1.child ![28,28,1] 7
def p28s117_2_4 : AnchorState := p28s117_2.child ![28,28,1] 4
def p28s117_3_0 : AnchorState := p28s117_3.child ![28,28,1] 0
def p28s117_3_1 : AnchorState := p28s117_3.child ![28,28,1] 1
def p28s117_3_3 : AnchorState := p28s117_3.child ![28,28,1] 3
def p28s117_5_0 : AnchorState := p28s117_5.child ![28,28,1] 0
def p28s117_5_2 : AnchorState := p28s117_5.child ![28,28,1] 2
def p28s117_9_0 : AnchorState := p28s117_9.child ![28,28,1] 0
def p28s117_11_1 : AnchorState := p28s117_11.child ![28,28,1] 1
end AstraSquares.Exact

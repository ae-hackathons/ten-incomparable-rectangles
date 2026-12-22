import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s43R : List Shape := [(1,1,28),(1,2,22),(1,3,21),(1,4,19),(1,5,18),(1,6,15),(1,7,14),(1,8,12),(1,9,11),(1,10,10)]
def p28s43 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s43R⟩
def p28s43_0 : AnchorState := p28s43.child ![28,28,1] 0
def p28s43_1 : AnchorState := p28s43.child ![28,28,1] 1
def p28s43_3 : AnchorState := p28s43.child ![28,28,1] 3
def p28s43_4 : AnchorState := p28s43.child ![28,28,1] 4
def p28s43_5 : AnchorState := p28s43.child ![28,28,1] 5
def p28s43_6 : AnchorState := p28s43.child ![28,28,1] 6
def p28s43_7 : AnchorState := p28s43.child ![28,28,1] 7
def p28s43_8 : AnchorState := p28s43.child ![28,28,1] 8
def p28s43_9 : AnchorState := p28s43.child ![28,28,1] 9
def p28s43_10 : AnchorState := p28s43.child ![28,28,1] 10
def p28s43_11 : AnchorState := p28s43.child ![28,28,1] 11
def p28s43_12 : AnchorState := p28s43.child ![28,28,1] 12
def p28s43_13 : AnchorState := p28s43.child ![28,28,1] 13
def p28s43_14 : AnchorState := p28s43.child ![28,28,1] 14
def p28s43_15 : AnchorState := p28s43.child ![28,28,1] 15
def p28s43_16 : AnchorState := p28s43.child ![28,28,1] 16
def p28s43_17 : AnchorState := p28s43.child ![28,28,1] 17
def p28s43_18 : AnchorState := p28s43.child ![28,28,1] 18
def p28s43_0_1 : AnchorState := p28s43_0.child ![28,28,1] 1
def p28s43_0_3 : AnchorState := p28s43_0.child ![28,28,1] 3
def p28s43_0_5 : AnchorState := p28s43_0.child ![28,28,1] 5
def p28s43_0_7 : AnchorState := p28s43_0.child ![28,28,1] 7
def p28s43_0_9 : AnchorState := p28s43_0.child ![28,28,1] 9
def p28s43_0_11 : AnchorState := p28s43_0.child ![28,28,1] 11
def p28s43_1_1 : AnchorState := p28s43_1.child ![28,28,1] 1
def p28s43_1_3 : AnchorState := p28s43_1.child ![28,28,1] 3
def p28s43_1_5 : AnchorState := p28s43_1.child ![28,28,1] 5
def p28s43_1_7 : AnchorState := p28s43_1.child ![28,28,1] 7
def p28s43_1_9 : AnchorState := p28s43_1.child ![28,28,1] 9
def p28s43_3_0 : AnchorState := p28s43_3.child ![28,28,1] 0
def p28s43_3_2 : AnchorState := p28s43_3.child ![28,28,1] 2
def p28s43_5_0 : AnchorState := p28s43_5.child ![28,28,1] 0
def p28s43_5_2 : AnchorState := p28s43_5.child ![28,28,1] 2
def p28s43_7_0 : AnchorState := p28s43_7.child ![28,28,1] 0
def p28s43_9_0 : AnchorState := p28s43_9.child ![28,28,1] 0
def p28s43_11_0 : AnchorState := p28s43_11.child ![28,28,1] 0
end AstraSquares.Exact

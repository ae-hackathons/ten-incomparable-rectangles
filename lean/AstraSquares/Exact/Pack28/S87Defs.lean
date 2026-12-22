import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s87R : List Shape := [(1,1,27),(1,2,21),(1,3,20),(1,4,19),(1,5,18),(1,6,16),(1,7,14),(1,8,12),(1,9,11),(1,10,10)]
def p28s87 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s87R⟩
def p28s87_1 : AnchorState := p28s87.child ![28,28,1] 1
def p28s87_3 : AnchorState := p28s87.child ![28,28,1] 3
def p28s87_4 : AnchorState := p28s87.child ![28,28,1] 4
def p28s87_5 : AnchorState := p28s87.child ![28,28,1] 5
def p28s87_6 : AnchorState := p28s87.child ![28,28,1] 6
def p28s87_7 : AnchorState := p28s87.child ![28,28,1] 7
def p28s87_8 : AnchorState := p28s87.child ![28,28,1] 8
def p28s87_9 : AnchorState := p28s87.child ![28,28,1] 9
def p28s87_10 : AnchorState := p28s87.child ![28,28,1] 10
def p28s87_11 : AnchorState := p28s87.child ![28,28,1] 11
def p28s87_12 : AnchorState := p28s87.child ![28,28,1] 12
def p28s87_13 : AnchorState := p28s87.child ![28,28,1] 13
def p28s87_14 : AnchorState := p28s87.child ![28,28,1] 14
def p28s87_15 : AnchorState := p28s87.child ![28,28,1] 15
def p28s87_16 : AnchorState := p28s87.child ![28,28,1] 16
def p28s87_17 : AnchorState := p28s87.child ![28,28,1] 17
def p28s87_18 : AnchorState := p28s87.child ![28,28,1] 18
def p28s87_1_1 : AnchorState := p28s87_1.child ![28,28,1] 1
def p28s87_1_3 : AnchorState := p28s87_1.child ![28,28,1] 3
def p28s87_1_5 : AnchorState := p28s87_1.child ![28,28,1] 5
def p28s87_1_7 : AnchorState := p28s87_1.child ![28,28,1] 7
def p28s87_1_9 : AnchorState := p28s87_1.child ![28,28,1] 9
def p28s87_3_0 : AnchorState := p28s87_3.child ![28,28,1] 0
def p28s87_3_2 : AnchorState := p28s87_3.child ![28,28,1] 2
def p28s87_5_0 : AnchorState := p28s87_5.child ![28,28,1] 0
def p28s87_5_2 : AnchorState := p28s87_5.child ![28,28,1] 2
def p28s87_7_0 : AnchorState := p28s87_7.child ![28,28,1] 0
def p28s87_9_0 : AnchorState := p28s87_9.child ![28,28,1] 0
def p28s87_11_0 : AnchorState := p28s87_11.child ![28,28,1] 0
end AstraSquares.Exact

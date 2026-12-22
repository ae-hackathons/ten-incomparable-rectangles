import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s109R : List Shape := [(1,1,26),(1,2,23),(1,3,21),(1,4,19),(1,5,18),(1,6,15),(1,7,14),(1,8,12),(1,9,11),(1,10,10)]
def p28s109 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s109R⟩
def p28s109_0 : AnchorState := p28s109.child ![28,28,1] 0
def p28s109_1 : AnchorState := p28s109.child ![28,28,1] 1
def p28s109_2 : AnchorState := p28s109.child ![28,28,1] 2
def p28s109_3 : AnchorState := p28s109.child ![28,28,1] 3
def p28s109_4 : AnchorState := p28s109.child ![28,28,1] 4
def p28s109_5 : AnchorState := p28s109.child ![28,28,1] 5
def p28s109_6 : AnchorState := p28s109.child ![28,28,1] 6
def p28s109_7 : AnchorState := p28s109.child ![28,28,1] 7
def p28s109_8 : AnchorState := p28s109.child ![28,28,1] 8
def p28s109_9 : AnchorState := p28s109.child ![28,28,1] 9
def p28s109_10 : AnchorState := p28s109.child ![28,28,1] 10
def p28s109_11 : AnchorState := p28s109.child ![28,28,1] 11
def p28s109_12 : AnchorState := p28s109.child ![28,28,1] 12
def p28s109_13 : AnchorState := p28s109.child ![28,28,1] 13
def p28s109_14 : AnchorState := p28s109.child ![28,28,1] 14
def p28s109_15 : AnchorState := p28s109.child ![28,28,1] 15
def p28s109_16 : AnchorState := p28s109.child ![28,28,1] 16
def p28s109_17 : AnchorState := p28s109.child ![28,28,1] 17
def p28s109_18 : AnchorState := p28s109.child ![28,28,1] 18
def p28s109_0_0 : AnchorState := p28s109_0.child ![28,28,1] 0
def p28s109_1_1 : AnchorState := p28s109_1.child ![28,28,1] 1
def p28s109_1_3 : AnchorState := p28s109_1.child ![28,28,1] 3
def p28s109_1_5 : AnchorState := p28s109_1.child ![28,28,1] 5
def p28s109_1_9 : AnchorState := p28s109_1.child ![28,28,1] 9
def p28s109_2_3 : AnchorState := p28s109_2.child ![28,28,1] 3
def p28s109_3_0 : AnchorState := p28s109_3.child ![28,28,1] 0
def p28s109_3_1 : AnchorState := p28s109_3.child ![28,28,1] 1
def p28s109_3_3 : AnchorState := p28s109_3.child ![28,28,1] 3
def p28s109_5_0 : AnchorState := p28s109_5.child ![28,28,1] 0
def p28s109_5_2 : AnchorState := p28s109_5.child ![28,28,1] 2
def p28s109_7_0 : AnchorState := p28s109_7.child ![28,28,1] 0
def p28s109_9_1 : AnchorState := p28s109_9.child ![28,28,1] 1
def p28s109_11_0 : AnchorState := p28s109_11.child ![28,28,1] 0
end AstraSquares.Exact

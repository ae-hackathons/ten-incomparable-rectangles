import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s131R : List Shape := [(1,1,25),(1,2,23),(1,3,21),(1,4,19),(1,5,17),(1,6,16),(1,7,14),(1,8,12),(1,9,11),(1,10,10)]
def p28s131 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s131R⟩
def p28s131_0 : AnchorState := p28s131.child ![28,28,1] 0
def p28s131_1 : AnchorState := p28s131.child ![28,28,1] 1
def p28s131_2 : AnchorState := p28s131.child ![28,28,1] 2
def p28s131_3 : AnchorState := p28s131.child ![28,28,1] 3
def p28s131_4 : AnchorState := p28s131.child ![28,28,1] 4
def p28s131_5 : AnchorState := p28s131.child ![28,28,1] 5
def p28s131_6 : AnchorState := p28s131.child ![28,28,1] 6
def p28s131_7 : AnchorState := p28s131.child ![28,28,1] 7
def p28s131_8 : AnchorState := p28s131.child ![28,28,1] 8
def p28s131_9 : AnchorState := p28s131.child ![28,28,1] 9
def p28s131_11 : AnchorState := p28s131.child ![28,28,1] 11
def p28s131_12 : AnchorState := p28s131.child ![28,28,1] 12
def p28s131_13 : AnchorState := p28s131.child ![28,28,1] 13
def p28s131_14 : AnchorState := p28s131.child ![28,28,1] 14
def p28s131_15 : AnchorState := p28s131.child ![28,28,1] 15
def p28s131_16 : AnchorState := p28s131.child ![28,28,1] 16
def p28s131_17 : AnchorState := p28s131.child ![28,28,1] 17
def p28s131_18 : AnchorState := p28s131.child ![28,28,1] 18
def p28s131_0_1 : AnchorState := p28s131_0.child ![28,28,1] 1
def p28s131_1_1 : AnchorState := p28s131_1.child ![28,28,1] 1
def p28s131_1_3 : AnchorState := p28s131_1.child ![28,28,1] 3
def p28s131_1_5 : AnchorState := p28s131_1.child ![28,28,1] 5
def p28s131_1_9 : AnchorState := p28s131_1.child ![28,28,1] 9
def p28s131_2_3 : AnchorState := p28s131_2.child ![28,28,1] 3
def p28s131_3_1 : AnchorState := p28s131_3.child ![28,28,1] 1
def p28s131_3_3 : AnchorState := p28s131_3.child ![28,28,1] 3
def p28s131_5_0 : AnchorState := p28s131_5.child ![28,28,1] 0
def p28s131_5_1 : AnchorState := p28s131_5.child ![28,28,1] 1
def p28s131_5_3 : AnchorState := p28s131_5.child ![28,28,1] 3
def p28s131_7_0 : AnchorState := p28s131_7.child ![28,28,1] 0
def p28s131_9_1 : AnchorState := p28s131_9.child ![28,28,1] 1
def p28s131_11_0 : AnchorState := p28s131_11.child ![28,28,1] 0
end AstraSquares.Exact

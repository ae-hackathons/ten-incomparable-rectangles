import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s120R : List Shape := [(1,1,25),(1,2,24),(1,3,23),(1,4,19),(1,5,18),(1,6,15),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s120 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s120R⟩
def p28s120_0 : AnchorState := p28s120.child ![28,28,1] 0
def p28s120_1 : AnchorState := p28s120.child ![28,28,1] 1
def p28s120_2 : AnchorState := p28s120.child ![28,28,1] 2
def p28s120_3 : AnchorState := p28s120.child ![28,28,1] 3
def p28s120_4 : AnchorState := p28s120.child ![28,28,1] 4
def p28s120_5 : AnchorState := p28s120.child ![28,28,1] 5
def p28s120_6 : AnchorState := p28s120.child ![28,28,1] 6
def p28s120_7 : AnchorState := p28s120.child ![28,28,1] 7
def p28s120_8 : AnchorState := p28s120.child ![28,28,1] 8
def p28s120_9 : AnchorState := p28s120.child ![28,28,1] 9
def p28s120_11 : AnchorState := p28s120.child ![28,28,1] 11
def p28s120_12 : AnchorState := p28s120.child ![28,28,1] 12
def p28s120_13 : AnchorState := p28s120.child ![28,28,1] 13
def p28s120_14 : AnchorState := p28s120.child ![28,28,1] 14
def p28s120_15 : AnchorState := p28s120.child ![28,28,1] 15
def p28s120_16 : AnchorState := p28s120.child ![28,28,1] 16
def p28s120_17 : AnchorState := p28s120.child ![28,28,1] 17
def p28s120_18 : AnchorState := p28s120.child ![28,28,1] 18
def p28s120_0_1 : AnchorState := p28s120_0.child ![28,28,1] 1
def p28s120_1_1 : AnchorState := p28s120_1.child ![28,28,1] 1
def p28s120_1_3 : AnchorState := p28s120_1.child ![28,28,1] 3
def p28s120_1_5 : AnchorState := p28s120_1.child ![28,28,1] 5
def p28s120_2_2 : AnchorState := p28s120_2.child ![28,28,1] 2
def p28s120_3_1 : AnchorState := p28s120_3.child ![28,28,1] 1
def p28s120_3_3 : AnchorState := p28s120_3.child ![28,28,1] 3
def p28s120_4_3 : AnchorState := p28s120_4.child ![28,28,1] 3
def p28s120_5_0 : AnchorState := p28s120_5.child ![28,28,1] 0
def p28s120_5_1 : AnchorState := p28s120_5.child ![28,28,1] 1
def p28s120_5_3 : AnchorState := p28s120_5.child ![28,28,1] 3
def p28s120_7_0 : AnchorState := p28s120_7.child ![28,28,1] 0
def p28s120_7_1 : AnchorState := p28s120_7.child ![28,28,1] 1
def p28s120_9_2 : AnchorState := p28s120_9.child ![28,28,1] 2
end AstraSquares.Exact

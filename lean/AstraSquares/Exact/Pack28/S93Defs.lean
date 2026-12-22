import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s93R : List Shape := [(1,1,26),(1,2,25),(1,3,23),(1,4,18),(1,5,17),(1,6,16),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s93 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s93R⟩
def p28s93_0 : AnchorState := p28s93.child ![28,28,1] 0
def p28s93_1 : AnchorState := p28s93.child ![28,28,1] 1
def p28s93_2 : AnchorState := p28s93.child ![28,28,1] 2
def p28s93_3 : AnchorState := p28s93.child ![28,28,1] 3
def p28s93_4 : AnchorState := p28s93.child ![28,28,1] 4
def p28s93_5 : AnchorState := p28s93.child ![28,28,1] 5
def p28s93_7 : AnchorState := p28s93.child ![28,28,1] 7
def p28s93_9 : AnchorState := p28s93.child ![28,28,1] 9
def p28s93_11 : AnchorState := p28s93.child ![28,28,1] 11
def p28s93_12 : AnchorState := p28s93.child ![28,28,1] 12
def p28s93_13 : AnchorState := p28s93.child ![28,28,1] 13
def p28s93_14 : AnchorState := p28s93.child ![28,28,1] 14
def p28s93_15 : AnchorState := p28s93.child ![28,28,1] 15
def p28s93_16 : AnchorState := p28s93.child ![28,28,1] 16
def p28s93_17 : AnchorState := p28s93.child ![28,28,1] 17
def p28s93_18 : AnchorState := p28s93.child ![28,28,1] 18
def p28s93_0_0 : AnchorState := p28s93_0.child ![28,28,1] 0
def p28s93_1_1 : AnchorState := p28s93_1.child ![28,28,1] 1
def p28s93_1_3 : AnchorState := p28s93_1.child ![28,28,1] 3
def p28s93_1_5 : AnchorState := p28s93_1.child ![28,28,1] 5
def p28s93_2_1 : AnchorState := p28s93_2.child ![28,28,1] 1
def p28s93_3_0 : AnchorState := p28s93_3.child ![28,28,1] 0
def p28s93_3_1 : AnchorState := p28s93_3.child ![28,28,1] 1
def p28s93_3_3 : AnchorState := p28s93_3.child ![28,28,1] 3
def p28s93_5_0 : AnchorState := p28s93_5.child ![28,28,1] 0
def p28s93_5_1 : AnchorState := p28s93_5.child ![28,28,1] 1
def p28s93_5_2 : AnchorState := p28s93_5.child ![28,28,1] 2
def p28s93_7_0 : AnchorState := p28s93_7.child ![28,28,1] 0
end AstraSquares.Exact

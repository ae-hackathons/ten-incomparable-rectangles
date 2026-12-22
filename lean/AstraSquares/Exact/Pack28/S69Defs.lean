import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s69R : List Shape := [(1,1,27),(1,2,24),(1,3,23),(1,4,20),(1,5,18),(1,6,14),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s69 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s69R⟩
def p28s69_1 : AnchorState := p28s69.child ![28,28,1] 1
def p28s69_3 : AnchorState := p28s69.child ![28,28,1] 3
def p28s69_5 : AnchorState := p28s69.child ![28,28,1] 5
def p28s69_6 : AnchorState := p28s69.child ![28,28,1] 6
def p28s69_7 : AnchorState := p28s69.child ![28,28,1] 7
def p28s69_8 : AnchorState := p28s69.child ![28,28,1] 8
def p28s69_9 : AnchorState := p28s69.child ![28,28,1] 9
def p28s69_11 : AnchorState := p28s69.child ![28,28,1] 11
def p28s69_12 : AnchorState := p28s69.child ![28,28,1] 12
def p28s69_13 : AnchorState := p28s69.child ![28,28,1] 13
def p28s69_14 : AnchorState := p28s69.child ![28,28,1] 14
def p28s69_15 : AnchorState := p28s69.child ![28,28,1] 15
def p28s69_16 : AnchorState := p28s69.child ![28,28,1] 16
def p28s69_17 : AnchorState := p28s69.child ![28,28,1] 17
def p28s69_18 : AnchorState := p28s69.child ![28,28,1] 18
def p28s69_1_1 : AnchorState := p28s69_1.child ![28,28,1] 1
def p28s69_1_3 : AnchorState := p28s69_1.child ![28,28,1] 3
def p28s69_1_5 : AnchorState := p28s69_1.child ![28,28,1] 5
def p28s69_3_0 : AnchorState := p28s69_3.child ![28,28,1] 0
def p28s69_3_2 : AnchorState := p28s69_3.child ![28,28,1] 2
def p28s69_5_0 : AnchorState := p28s69_5.child ![28,28,1] 0
def p28s69_5_2 : AnchorState := p28s69_5.child ![28,28,1] 2
def p28s69_7_0 : AnchorState := p28s69_7.child ![28,28,1] 0
end AstraSquares.Exact

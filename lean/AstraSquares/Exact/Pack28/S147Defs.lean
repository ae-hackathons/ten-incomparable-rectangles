import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s147R : List Shape := [(1,1,24),(1,2,23),(1,3,21),(1,4,20),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,11),(1,10,10)]
def p28s147 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s147R⟩
def p28s147_0 : AnchorState := p28s147.child ![28,28,1] 0
def p28s147_1 : AnchorState := p28s147.child ![28,28,1] 1
def p28s147_2 : AnchorState := p28s147.child ![28,28,1] 2
def p28s147_3 : AnchorState := p28s147.child ![28,28,1] 3
def p28s147_4 : AnchorState := p28s147.child ![28,28,1] 4
def p28s147_5 : AnchorState := p28s147.child ![28,28,1] 5
def p28s147_6 : AnchorState := p28s147.child ![28,28,1] 6
def p28s147_7 : AnchorState := p28s147.child ![28,28,1] 7
def p28s147_8 : AnchorState := p28s147.child ![28,28,1] 8
def p28s147_9 : AnchorState := p28s147.child ![28,28,1] 9
def p28s147_10 : AnchorState := p28s147.child ![28,28,1] 10
def p28s147_11 : AnchorState := p28s147.child ![28,28,1] 11
def p28s147_12 : AnchorState := p28s147.child ![28,28,1] 12
def p28s147_13 : AnchorState := p28s147.child ![28,28,1] 13
def p28s147_14 : AnchorState := p28s147.child ![28,28,1] 14
def p28s147_15 : AnchorState := p28s147.child ![28,28,1] 15
def p28s147_16 : AnchorState := p28s147.child ![28,28,1] 16
def p28s147_17 : AnchorState := p28s147.child ![28,28,1] 17
def p28s147_18 : AnchorState := p28s147.child ![28,28,1] 18
def p28s147_0_2 : AnchorState := p28s147_0.child ![28,28,1] 2
def p28s147_1_1 : AnchorState := p28s147_1.child ![28,28,1] 1
def p28s147_1_3 : AnchorState := p28s147_1.child ![28,28,1] 3
def p28s147_1_5 : AnchorState := p28s147_1.child ![28,28,1] 5
def p28s147_2_3 : AnchorState := p28s147_2.child ![28,28,1] 3
def p28s147_3_1 : AnchorState := p28s147_3.child ![28,28,1] 1
def p28s147_3_3 : AnchorState := p28s147_3.child ![28,28,1] 3
def p28s147_3_7 : AnchorState := p28s147_3.child ![28,28,1] 7
def p28s147_5_1 : AnchorState := p28s147_5.child ![28,28,1] 1
def p28s147_5_3 : AnchorState := p28s147_5.child ![28,28,1] 3
def p28s147_7_0 : AnchorState := p28s147_7.child ![28,28,1] 0
def p28s147_7_1 : AnchorState := p28s147_7.child ![28,28,1] 1
def p28s147_9_1 : AnchorState := p28s147_9.child ![28,28,1] 1
def p28s147_9_2 : AnchorState := p28s147_9.child ![28,28,1] 2
end AstraSquares.Exact

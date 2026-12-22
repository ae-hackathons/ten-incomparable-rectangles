import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s105R : List Shape := [(1,1,26),(1,2,24),(1,3,20),(1,4,19),(1,5,17),(1,6,16),(1,7,14),(1,8,12),(1,9,11),(1,10,10)]
def p28s105 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s105R⟩
def p28s105_0 : AnchorState := p28s105.child ![28,28,1] 0
def p28s105_1 : AnchorState := p28s105.child ![28,28,1] 1
def p28s105_2 : AnchorState := p28s105.child ![28,28,1] 2
def p28s105_3 : AnchorState := p28s105.child ![28,28,1] 3
def p28s105_5 : AnchorState := p28s105.child ![28,28,1] 5
def p28s105_6 : AnchorState := p28s105.child ![28,28,1] 6
def p28s105_7 : AnchorState := p28s105.child ![28,28,1] 7
def p28s105_9 : AnchorState := p28s105.child ![28,28,1] 9
def p28s105_10 : AnchorState := p28s105.child ![28,28,1] 10
def p28s105_11 : AnchorState := p28s105.child ![28,28,1] 11
def p28s105_12 : AnchorState := p28s105.child ![28,28,1] 12
def p28s105_13 : AnchorState := p28s105.child ![28,28,1] 13
def p28s105_14 : AnchorState := p28s105.child ![28,28,1] 14
def p28s105_15 : AnchorState := p28s105.child ![28,28,1] 15
def p28s105_16 : AnchorState := p28s105.child ![28,28,1] 16
def p28s105_17 : AnchorState := p28s105.child ![28,28,1] 17
def p28s105_18 : AnchorState := p28s105.child ![28,28,1] 18
def p28s105_0_0 : AnchorState := p28s105_0.child ![28,28,1] 0
def p28s105_1_1 : AnchorState := p28s105_1.child ![28,28,1] 1
def p28s105_1_3 : AnchorState := p28s105_1.child ![28,28,1] 3
def p28s105_1_7 : AnchorState := p28s105_1.child ![28,28,1] 7
def p28s105_2_2 : AnchorState := p28s105_2.child ![28,28,1] 2
def p28s105_3_0 : AnchorState := p28s105_3.child ![28,28,1] 0
def p28s105_3_1 : AnchorState := p28s105_3.child ![28,28,1] 1
def p28s105_3_3 : AnchorState := p28s105_3.child ![28,28,1] 3
def p28s105_5_0 : AnchorState := p28s105_5.child ![28,28,1] 0
def p28s105_5_2 : AnchorState := p28s105_5.child ![28,28,1] 2
def p28s105_7_1 : AnchorState := p28s105_7.child ![28,28,1] 1
def p28s105_9_0 : AnchorState := p28s105_9.child ![28,28,1] 0
end AstraSquares.Exact

import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s139R : List Shape := [(1,1,25),(1,2,21),(1,3,20),(1,4,19),(1,5,17),(1,6,16),(1,7,15),(1,8,12),(1,9,11),(1,10,10)]
def p28s139 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s139R⟩
def p28s139_0 : AnchorState := p28s139.child ![28,28,1] 0
def p28s139_1 : AnchorState := p28s139.child ![28,28,1] 1
def p28s139_2 : AnchorState := p28s139.child ![28,28,1] 2
def p28s139_3 : AnchorState := p28s139.child ![28,28,1] 3
def p28s139_4 : AnchorState := p28s139.child ![28,28,1] 4
def p28s139_5 : AnchorState := p28s139.child ![28,28,1] 5
def p28s139_6 : AnchorState := p28s139.child ![28,28,1] 6
def p28s139_7 : AnchorState := p28s139.child ![28,28,1] 7
def p28s139_8 : AnchorState := p28s139.child ![28,28,1] 8
def p28s139_9 : AnchorState := p28s139.child ![28,28,1] 9
def p28s139_10 : AnchorState := p28s139.child ![28,28,1] 10
def p28s139_11 : AnchorState := p28s139.child ![28,28,1] 11
def p28s139_12 : AnchorState := p28s139.child ![28,28,1] 12
def p28s139_13 : AnchorState := p28s139.child ![28,28,1] 13
def p28s139_14 : AnchorState := p28s139.child ![28,28,1] 14
def p28s139_15 : AnchorState := p28s139.child ![28,28,1] 15
def p28s139_16 : AnchorState := p28s139.child ![28,28,1] 16
def p28s139_17 : AnchorState := p28s139.child ![28,28,1] 17
def p28s139_18 : AnchorState := p28s139.child ![28,28,1] 18
def p28s139_0_1 : AnchorState := p28s139_0.child ![28,28,1] 1
def p28s139_1_1 : AnchorState := p28s139_1.child ![28,28,1] 1
def p28s139_1_3 : AnchorState := p28s139_1.child ![28,28,1] 3
def p28s139_1_5 : AnchorState := p28s139_1.child ![28,28,1] 5
def p28s139_1_9 : AnchorState := p28s139_1.child ![28,28,1] 9
def p28s139_3_1 : AnchorState := p28s139_3.child ![28,28,1] 1
def p28s139_3_9 : AnchorState := p28s139_3.child ![28,28,1] 9
def p28s139_5_0 : AnchorState := p28s139_5.child ![28,28,1] 0
def p28s139_5_1 : AnchorState := p28s139_5.child ![28,28,1] 1
def p28s139_7_0 : AnchorState := p28s139_7.child ![28,28,1] 0
def p28s139_11_0 : AnchorState := p28s139_11.child ![28,28,1] 0
def p28s139_11_2 : AnchorState := p28s139_11.child ![28,28,1] 2
end AstraSquares.Exact

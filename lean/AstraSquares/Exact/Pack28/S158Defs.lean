import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s158R : List Shape := [(1,1,23),(1,2,22),(1,3,21),(1,4,20),(1,5,17),(1,6,16),(1,7,14),(1,8,12),(1,9,11),(1,10,10)]
def p28s158 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s158R⟩
def p28s158_0 : AnchorState := p28s158.child ![28,28,1] 0
def p28s158_1 : AnchorState := p28s158.child ![28,28,1] 1
def p28s158_2 : AnchorState := p28s158.child ![28,28,1] 2
def p28s158_3 : AnchorState := p28s158.child ![28,28,1] 3
def p28s158_4 : AnchorState := p28s158.child ![28,28,1] 4
def p28s158_5 : AnchorState := p28s158.child ![28,28,1] 5
def p28s158_6 : AnchorState := p28s158.child ![28,28,1] 6
def p28s158_7 : AnchorState := p28s158.child ![28,28,1] 7
def p28s158_8 : AnchorState := p28s158.child ![28,28,1] 8
def p28s158_9 : AnchorState := p28s158.child ![28,28,1] 9
def p28s158_10 : AnchorState := p28s158.child ![28,28,1] 10
def p28s158_11 : AnchorState := p28s158.child ![28,28,1] 11
def p28s158_12 : AnchorState := p28s158.child ![28,28,1] 12
def p28s158_13 : AnchorState := p28s158.child ![28,28,1] 13
def p28s158_14 : AnchorState := p28s158.child ![28,28,1] 14
def p28s158_15 : AnchorState := p28s158.child ![28,28,1] 15
def p28s158_16 : AnchorState := p28s158.child ![28,28,1] 16
def p28s158_17 : AnchorState := p28s158.child ![28,28,1] 17
def p28s158_18 : AnchorState := p28s158.child ![28,28,1] 18
def p28s158_0_3 : AnchorState := p28s158_0.child ![28,28,1] 3
def p28s158_1_1 : AnchorState := p28s158_1.child ![28,28,1] 1
def p28s158_1_3 : AnchorState := p28s158_1.child ![28,28,1] 3
def p28s158_1_5 : AnchorState := p28s158_1.child ![28,28,1] 5
def p28s158_1_7 : AnchorState := p28s158_1.child ![28,28,1] 7
def p28s158_2_4 : AnchorState := p28s158_2.child ![28,28,1] 4
def p28s158_3_1 : AnchorState := p28s158_3.child ![28,28,1] 1
def p28s158_3_3 : AnchorState := p28s158_3.child ![28,28,1] 3
def p28s158_3_7 : AnchorState := p28s158_3.child ![28,28,1] 7
def p28s158_5_1 : AnchorState := p28s158_5.child ![28,28,1] 1
def p28s158_5_3 : AnchorState := p28s158_5.child ![28,28,1] 3
def p28s158_7_1 : AnchorState := p28s158_7.child ![28,28,1] 1
def p28s158_9_0 : AnchorState := p28s158_9.child ![28,28,1] 0
def p28s158_9_1 : AnchorState := p28s158_9.child ![28,28,1] 1
def p28s158_9_3 : AnchorState := p28s158_9.child ![28,28,1] 3
def p28s158_11_1 : AnchorState := p28s158_11.child ![28,28,1] 1
end AstraSquares.Exact

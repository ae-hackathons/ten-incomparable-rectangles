import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s129R : List Shape := [(1,1,25),(1,2,23),(1,3,22),(1,4,20),(1,5,17),(1,6,16),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s129 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s129R⟩
def p28s129_0 : AnchorState := p28s129.child ![28,28,1] 0
def p28s129_1 : AnchorState := p28s129.child ![28,28,1] 1
def p28s129_2 : AnchorState := p28s129.child ![28,28,1] 2
def p28s129_3 : AnchorState := p28s129.child ![28,28,1] 3
def p28s129_4 : AnchorState := p28s129.child ![28,28,1] 4
def p28s129_5 : AnchorState := p28s129.child ![28,28,1] 5
def p28s129_6 : AnchorState := p28s129.child ![28,28,1] 6
def p28s129_7 : AnchorState := p28s129.child ![28,28,1] 7
def p28s129_8 : AnchorState := p28s129.child ![28,28,1] 8
def p28s129_9 : AnchorState := p28s129.child ![28,28,1] 9
def p28s129_10 : AnchorState := p28s129.child ![28,28,1] 10
def p28s129_11 : AnchorState := p28s129.child ![28,28,1] 11
def p28s129_12 : AnchorState := p28s129.child ![28,28,1] 12
def p28s129_13 : AnchorState := p28s129.child ![28,28,1] 13
def p28s129_14 : AnchorState := p28s129.child ![28,28,1] 14
def p28s129_15 : AnchorState := p28s129.child ![28,28,1] 15
def p28s129_16 : AnchorState := p28s129.child ![28,28,1] 16
def p28s129_17 : AnchorState := p28s129.child ![28,28,1] 17
def p28s129_18 : AnchorState := p28s129.child ![28,28,1] 18
def p28s129_0_1 : AnchorState := p28s129_0.child ![28,28,1] 1
def p28s129_1_1 : AnchorState := p28s129_1.child ![28,28,1] 1
def p28s129_1_3 : AnchorState := p28s129_1.child ![28,28,1] 3
def p28s129_1_5 : AnchorState := p28s129_1.child ![28,28,1] 5
def p28s129_1_7 : AnchorState := p28s129_1.child ![28,28,1] 7
def p28s129_2_3 : AnchorState := p28s129_2.child ![28,28,1] 3
def p28s129_3_1 : AnchorState := p28s129_3.child ![28,28,1] 1
def p28s129_3_3 : AnchorState := p28s129_3.child ![28,28,1] 3
def p28s129_3_5 : AnchorState := p28s129_3.child ![28,28,1] 5
def p28s129_4_4 : AnchorState := p28s129_4.child ![28,28,1] 4
def p28s129_5_0 : AnchorState := p28s129_5.child ![28,28,1] 0
def p28s129_5_1 : AnchorState := p28s129_5.child ![28,28,1] 1
def p28s129_5_3 : AnchorState := p28s129_5.child ![28,28,1] 3
def p28s129_7_0 : AnchorState := p28s129_7.child ![28,28,1] 0
def p28s129_7_2 : AnchorState := p28s129_7.child ![28,28,1] 2
def p28s129_9_0 : AnchorState := p28s129_9.child ![28,28,1] 0
def p28s129_9_1 : AnchorState := p28s129_9.child ![28,28,1] 1
def p28s129_11_2 : AnchorState := p28s129_11.child ![28,28,1] 2
end AstraSquares.Exact

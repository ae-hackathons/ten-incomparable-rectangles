import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s128R : List Shape := [(1,1,25),(1,2,23),(1,3,22),(1,4,21),(1,5,16),(1,6,15),(1,7,14),(1,8,12),(1,9,11),(1,10,10)]
def p28s128 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s128R⟩
def p28s128_0 : AnchorState := p28s128.child ![28,28,1] 0
def p28s128_1 : AnchorState := p28s128.child ![28,28,1] 1
def p28s128_2 : AnchorState := p28s128.child ![28,28,1] 2
def p28s128_3 : AnchorState := p28s128.child ![28,28,1] 3
def p28s128_4 : AnchorState := p28s128.child ![28,28,1] 4
def p28s128_5 : AnchorState := p28s128.child ![28,28,1] 5
def p28s128_7 : AnchorState := p28s128.child ![28,28,1] 7
def p28s128_8 : AnchorState := p28s128.child ![28,28,1] 8
def p28s128_9 : AnchorState := p28s128.child ![28,28,1] 9
def p28s128_10 : AnchorState := p28s128.child ![28,28,1] 10
def p28s128_11 : AnchorState := p28s128.child ![28,28,1] 11
def p28s128_13 : AnchorState := p28s128.child ![28,28,1] 13
def p28s128_14 : AnchorState := p28s128.child ![28,28,1] 14
def p28s128_15 : AnchorState := p28s128.child ![28,28,1] 15
def p28s128_16 : AnchorState := p28s128.child ![28,28,1] 16
def p28s128_17 : AnchorState := p28s128.child ![28,28,1] 17
def p28s128_18 : AnchorState := p28s128.child ![28,28,1] 18
def p28s128_0_1 : AnchorState := p28s128_0.child ![28,28,1] 1
def p28s128_1_1 : AnchorState := p28s128_1.child ![28,28,1] 1
def p28s128_1_3 : AnchorState := p28s128_1.child ![28,28,1] 3
def p28s128_1_5 : AnchorState := p28s128_1.child ![28,28,1] 5
def p28s128_2_3 : AnchorState := p28s128_2.child ![28,28,1] 3
def p28s128_3_1 : AnchorState := p28s128_3.child ![28,28,1] 1
def p28s128_3_3 : AnchorState := p28s128_3.child ![28,28,1] 3
def p28s128_3_5 : AnchorState := p28s128_3.child ![28,28,1] 5
def p28s128_4_4 : AnchorState := p28s128_4.child ![28,28,1] 4
def p28s128_5_0 : AnchorState := p28s128_5.child ![28,28,1] 0
def p28s128_5_1 : AnchorState := p28s128_5.child ![28,28,1] 1
def p28s128_5_3 : AnchorState := p28s128_5.child ![28,28,1] 3
def p28s128_7_0 : AnchorState := p28s128_7.child ![28,28,1] 0
def p28s128_7_2 : AnchorState := p28s128_7.child ![28,28,1] 2
def p28s128_9_1 : AnchorState := p28s128_9.child ![28,28,1] 1
def p28s128_11_2 : AnchorState := p28s128_11.child ![28,28,1] 2
end AstraSquares.Exact

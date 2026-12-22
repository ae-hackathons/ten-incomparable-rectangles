import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s151R : List Shape := [(1,1,24),(1,2,22),(1,3,21),(1,4,20),(1,5,18),(1,6,15),(1,7,14),(1,8,12),(1,9,11),(1,10,10)]
def p28s151 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s151R⟩
def p28s151_0 : AnchorState := p28s151.child ![28,28,1] 0
def p28s151_1 : AnchorState := p28s151.child ![28,28,1] 1
def p28s151_2 : AnchorState := p28s151.child ![28,28,1] 2
def p28s151_3 : AnchorState := p28s151.child ![28,28,1] 3
def p28s151_4 : AnchorState := p28s151.child ![28,28,1] 4
def p28s151_5 : AnchorState := p28s151.child ![28,28,1] 5
def p28s151_6 : AnchorState := p28s151.child ![28,28,1] 6
def p28s151_7 : AnchorState := p28s151.child ![28,28,1] 7
def p28s151_8 : AnchorState := p28s151.child ![28,28,1] 8
def p28s151_9 : AnchorState := p28s151.child ![28,28,1] 9
def p28s151_10 : AnchorState := p28s151.child ![28,28,1] 10
def p28s151_11 : AnchorState := p28s151.child ![28,28,1] 11
def p28s151_12 : AnchorState := p28s151.child ![28,28,1] 12
def p28s151_13 : AnchorState := p28s151.child ![28,28,1] 13
def p28s151_14 : AnchorState := p28s151.child ![28,28,1] 14
def p28s151_15 : AnchorState := p28s151.child ![28,28,1] 15
def p28s151_16 : AnchorState := p28s151.child ![28,28,1] 16
def p28s151_17 : AnchorState := p28s151.child ![28,28,1] 17
def p28s151_18 : AnchorState := p28s151.child ![28,28,1] 18
def p28s151_0_2 : AnchorState := p28s151_0.child ![28,28,1] 2
def p28s151_1_1 : AnchorState := p28s151_1.child ![28,28,1] 1
def p28s151_1_3 : AnchorState := p28s151_1.child ![28,28,1] 3
def p28s151_1_5 : AnchorState := p28s151_1.child ![28,28,1] 5
def p28s151_1_7 : AnchorState := p28s151_1.child ![28,28,1] 7
def p28s151_2_4 : AnchorState := p28s151_2.child ![28,28,1] 4
def p28s151_3_1 : AnchorState := p28s151_3.child ![28,28,1] 1
def p28s151_3_3 : AnchorState := p28s151_3.child ![28,28,1] 3
def p28s151_4_5 : AnchorState := p28s151_4.child ![28,28,1] 5
def p28s151_5_1 : AnchorState := p28s151_5.child ![28,28,1] 1
def p28s151_5_3 : AnchorState := p28s151_5.child ![28,28,1] 3
def p28s151_7_0 : AnchorState := p28s151_7.child ![28,28,1] 0
def p28s151_7_1 : AnchorState := p28s151_7.child ![28,28,1] 1
def p28s151_9_0 : AnchorState := p28s151_9.child ![28,28,1] 0
def p28s151_11_1 : AnchorState := p28s151_11.child ![28,28,1] 1
end AstraSquares.Exact

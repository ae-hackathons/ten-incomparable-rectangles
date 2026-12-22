import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s121R : List Shape := [(1,1,25),(1,2,24),(1,3,22),(1,4,21),(1,5,17),(1,6,15),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s121 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s121R⟩
def p28s121_0 : AnchorState := p28s121.child ![28,28,1] 0
def p28s121_1 : AnchorState := p28s121.child ![28,28,1] 1
def p28s121_2 : AnchorState := p28s121.child ![28,28,1] 2
def p28s121_3 : AnchorState := p28s121.child ![28,28,1] 3
def p28s121_4 : AnchorState := p28s121.child ![28,28,1] 4
def p28s121_5 : AnchorState := p28s121.child ![28,28,1] 5
def p28s121_7 : AnchorState := p28s121.child ![28,28,1] 7
def p28s121_9 : AnchorState := p28s121.child ![28,28,1] 9
def p28s121_10 : AnchorState := p28s121.child ![28,28,1] 10
def p28s121_11 : AnchorState := p28s121.child ![28,28,1] 11
def p28s121_12 : AnchorState := p28s121.child ![28,28,1] 12
def p28s121_13 : AnchorState := p28s121.child ![28,28,1] 13
def p28s121_14 : AnchorState := p28s121.child ![28,28,1] 14
def p28s121_15 : AnchorState := p28s121.child ![28,28,1] 15
def p28s121_16 : AnchorState := p28s121.child ![28,28,1] 16
def p28s121_17 : AnchorState := p28s121.child ![28,28,1] 17
def p28s121_18 : AnchorState := p28s121.child ![28,28,1] 18
def p28s121_0_1 : AnchorState := p28s121_0.child ![28,28,1] 1
def p28s121_1_1 : AnchorState := p28s121_1.child ![28,28,1] 1
def p28s121_1_3 : AnchorState := p28s121_1.child ![28,28,1] 3
def p28s121_2_2 : AnchorState := p28s121_2.child ![28,28,1] 2
def p28s121_3_1 : AnchorState := p28s121_3.child ![28,28,1] 1
def p28s121_3_3 : AnchorState := p28s121_3.child ![28,28,1] 3
def p28s121_3_5 : AnchorState := p28s121_3.child ![28,28,1] 5
def p28s121_4_4 : AnchorState := p28s121_4.child ![28,28,1] 4
def p28s121_5_0 : AnchorState := p28s121_5.child ![28,28,1] 0
def p28s121_5_1 : AnchorState := p28s121_5.child ![28,28,1] 1
def p28s121_5_3 : AnchorState := p28s121_5.child ![28,28,1] 3
def p28s121_7_1 : AnchorState := p28s121_7.child ![28,28,1] 1
def p28s121_7_2 : AnchorState := p28s121_7.child ![28,28,1] 2
def p28s121_11_2 : AnchorState := p28s121_11.child ![28,28,1] 2
end AstraSquares.Exact

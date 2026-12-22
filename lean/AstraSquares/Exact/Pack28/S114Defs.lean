import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s114R : List Shape := [(1,1,26),(1,2,22),(1,3,21),(1,4,20),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,11),(1,10,10)]
def p28s114 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s114R⟩
def p28s114_0 : AnchorState := p28s114.child ![28,28,1] 0
def p28s114_1 : AnchorState := p28s114.child ![28,28,1] 1
def p28s114_2 : AnchorState := p28s114.child ![28,28,1] 2
def p28s114_3 : AnchorState := p28s114.child ![28,28,1] 3
def p28s114_4 : AnchorState := p28s114.child ![28,28,1] 4
def p28s114_5 : AnchorState := p28s114.child ![28,28,1] 5
def p28s114_6 : AnchorState := p28s114.child ![28,28,1] 6
def p28s114_7 : AnchorState := p28s114.child ![28,28,1] 7
def p28s114_8 : AnchorState := p28s114.child ![28,28,1] 8
def p28s114_9 : AnchorState := p28s114.child ![28,28,1] 9
def p28s114_10 : AnchorState := p28s114.child ![28,28,1] 10
def p28s114_11 : AnchorState := p28s114.child ![28,28,1] 11
def p28s114_12 : AnchorState := p28s114.child ![28,28,1] 12
def p28s114_13 : AnchorState := p28s114.child ![28,28,1] 13
def p28s114_14 : AnchorState := p28s114.child ![28,28,1] 14
def p28s114_15 : AnchorState := p28s114.child ![28,28,1] 15
def p28s114_16 : AnchorState := p28s114.child ![28,28,1] 16
def p28s114_17 : AnchorState := p28s114.child ![28,28,1] 17
def p28s114_18 : AnchorState := p28s114.child ![28,28,1] 18
def p28s114_0_0 : AnchorState := p28s114_0.child ![28,28,1] 0
def p28s114_1_1 : AnchorState := p28s114_1.child ![28,28,1] 1
def p28s114_1_3 : AnchorState := p28s114_1.child ![28,28,1] 3
def p28s114_1_5 : AnchorState := p28s114_1.child ![28,28,1] 5
def p28s114_1_7 : AnchorState := p28s114_1.child ![28,28,1] 7
def p28s114_2_4 : AnchorState := p28s114_2.child ![28,28,1] 4
def p28s114_3_0 : AnchorState := p28s114_3.child ![28,28,1] 0
def p28s114_3_1 : AnchorState := p28s114_3.child ![28,28,1] 1
def p28s114_3_3 : AnchorState := p28s114_3.child ![28,28,1] 3
def p28s114_5_0 : AnchorState := p28s114_5.child ![28,28,1] 0
def p28s114_5_2 : AnchorState := p28s114_5.child ![28,28,1] 2
def p28s114_7_0 : AnchorState := p28s114_7.child ![28,28,1] 0
def p28s114_9_0 : AnchorState := p28s114_9.child ![28,28,1] 0
def p28s114_11_1 : AnchorState := p28s114_11.child ![28,28,1] 1
end AstraSquares.Exact

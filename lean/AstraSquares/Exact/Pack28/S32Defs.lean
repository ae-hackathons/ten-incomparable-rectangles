import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s32R : List Shape := [(1,1,28),(1,2,24),(1,3,22),(1,4,19),(1,5,18),(1,6,15),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s32 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s32R⟩
def p28s32_0 : AnchorState := p28s32.child ![28,28,1] 0
def p28s32_1 : AnchorState := p28s32.child ![28,28,1] 1
def p28s32_2 : AnchorState := p28s32.child ![28,28,1] 2
def p28s32_3 : AnchorState := p28s32.child ![28,28,1] 3
def p28s32_5 : AnchorState := p28s32.child ![28,28,1] 5
def p28s32_6 : AnchorState := p28s32.child ![28,28,1] 6
def p28s32_7 : AnchorState := p28s32.child ![28,28,1] 7
def p28s32_8 : AnchorState := p28s32.child ![28,28,1] 8
def p28s32_9 : AnchorState := p28s32.child ![28,28,1] 9
def p28s32_10 : AnchorState := p28s32.child ![28,28,1] 10
def p28s32_11 : AnchorState := p28s32.child ![28,28,1] 11
def p28s32_12 : AnchorState := p28s32.child ![28,28,1] 12
def p28s32_13 : AnchorState := p28s32.child ![28,28,1] 13
def p28s32_14 : AnchorState := p28s32.child ![28,28,1] 14
def p28s32_15 : AnchorState := p28s32.child ![28,28,1] 15
def p28s32_16 : AnchorState := p28s32.child ![28,28,1] 16
def p28s32_17 : AnchorState := p28s32.child ![28,28,1] 17
def p28s32_18 : AnchorState := p28s32.child ![28,28,1] 18
def p28s32_0_1 : AnchorState := p28s32_0.child ![28,28,1] 1
def p28s32_0_3 : AnchorState := p28s32_0.child ![28,28,1] 3
def p28s32_0_5 : AnchorState := p28s32_0.child ![28,28,1] 5
def p28s32_0_9 : AnchorState := p28s32_0.child ![28,28,1] 9
def p28s32_1_1 : AnchorState := p28s32_1.child ![28,28,1] 1
def p28s32_1_3 : AnchorState := p28s32_1.child ![28,28,1] 3
def p28s32_1_7 : AnchorState := p28s32_1.child ![28,28,1] 7
def p28s32_3_0 : AnchorState := p28s32_3.child ![28,28,1] 0
def p28s32_3_2 : AnchorState := p28s32_3.child ![28,28,1] 2
def p28s32_3_4 : AnchorState := p28s32_3.child ![28,28,1] 4
def p28s32_5_0 : AnchorState := p28s32_5.child ![28,28,1] 0
def p28s32_5_2 : AnchorState := p28s32_5.child ![28,28,1] 2
def p28s32_7_2 : AnchorState := p28s32_7.child ![28,28,1] 2
def p28s32_9_0 : AnchorState := p28s32_9.child ![28,28,1] 0
end AstraSquares.Exact

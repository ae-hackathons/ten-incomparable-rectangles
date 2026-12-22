import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s134R : List Shape := [(1,1,25),(1,2,22),(1,3,21),(1,4,19),(1,5,17),(1,6,15),(1,7,14),(1,8,13),(1,9,11),(1,10,10)]
def p28s134 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s134R⟩
def p28s134_0 : AnchorState := p28s134.child ![28,28,1] 0
def p28s134_1 : AnchorState := p28s134.child ![28,28,1] 1
def p28s134_2 : AnchorState := p28s134.child ![28,28,1] 2
def p28s134_3 : AnchorState := p28s134.child ![28,28,1] 3
def p28s134_4 : AnchorState := p28s134.child ![28,28,1] 4
def p28s134_5 : AnchorState := p28s134.child ![28,28,1] 5
def p28s134_6 : AnchorState := p28s134.child ![28,28,1] 6
def p28s134_7 : AnchorState := p28s134.child ![28,28,1] 7
def p28s134_8 : AnchorState := p28s134.child ![28,28,1] 8
def p28s134_9 : AnchorState := p28s134.child ![28,28,1] 9
def p28s134_10 : AnchorState := p28s134.child ![28,28,1] 10
def p28s134_11 : AnchorState := p28s134.child ![28,28,1] 11
def p28s134_12 : AnchorState := p28s134.child ![28,28,1] 12
def p28s134_13 : AnchorState := p28s134.child ![28,28,1] 13
def p28s134_14 : AnchorState := p28s134.child ![28,28,1] 14
def p28s134_15 : AnchorState := p28s134.child ![28,28,1] 15
def p28s134_16 : AnchorState := p28s134.child ![28,28,1] 16
def p28s134_17 : AnchorState := p28s134.child ![28,28,1] 17
def p28s134_18 : AnchorState := p28s134.child ![28,28,1] 18
def p28s134_0_1 : AnchorState := p28s134_0.child ![28,28,1] 1
def p28s134_1_1 : AnchorState := p28s134_1.child ![28,28,1] 1
def p28s134_1_3 : AnchorState := p28s134_1.child ![28,28,1] 3
def p28s134_1_5 : AnchorState := p28s134_1.child ![28,28,1] 5
def p28s134_1_7 : AnchorState := p28s134_1.child ![28,28,1] 7
def p28s134_1_9 : AnchorState := p28s134_1.child ![28,28,1] 9
def p28s134_2_4 : AnchorState := p28s134_2.child ![28,28,1] 4
def p28s134_3_1 : AnchorState := p28s134_3.child ![28,28,1] 1
def p28s134_3_3 : AnchorState := p28s134_3.child ![28,28,1] 3
def p28s134_5_0 : AnchorState := p28s134_5.child ![28,28,1] 0
def p28s134_5_1 : AnchorState := p28s134_5.child ![28,28,1] 1
def p28s134_5_3 : AnchorState := p28s134_5.child ![28,28,1] 3
def p28s134_7_0 : AnchorState := p28s134_7.child ![28,28,1] 0
def p28s134_9_0 : AnchorState := p28s134_9.child ![28,28,1] 0
def p28s134_11_0 : AnchorState := p28s134_11.child ![28,28,1] 0
def p28s134_11_1 : AnchorState := p28s134_11.child ![28,28,1] 1
end AstraSquares.Exact

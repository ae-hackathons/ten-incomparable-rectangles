import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s116R : List Shape := [(1,1,26),(1,2,22),(1,3,20),(1,4,18),(1,5,17),(1,6,16),(1,7,14),(1,8,13),(1,9,11),(1,10,10)]
def p28s116 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s116R⟩
def p28s116_0 : AnchorState := p28s116.child ![28,28,1] 0
def p28s116_1 : AnchorState := p28s116.child ![28,28,1] 1
def p28s116_2 : AnchorState := p28s116.child ![28,28,1] 2
def p28s116_3 : AnchorState := p28s116.child ![28,28,1] 3
def p28s116_4 : AnchorState := p28s116.child ![28,28,1] 4
def p28s116_5 : AnchorState := p28s116.child ![28,28,1] 5
def p28s116_6 : AnchorState := p28s116.child ![28,28,1] 6
def p28s116_7 : AnchorState := p28s116.child ![28,28,1] 7
def p28s116_8 : AnchorState := p28s116.child ![28,28,1] 8
def p28s116_9 : AnchorState := p28s116.child ![28,28,1] 9
def p28s116_10 : AnchorState := p28s116.child ![28,28,1] 10
def p28s116_11 : AnchorState := p28s116.child ![28,28,1] 11
def p28s116_12 : AnchorState := p28s116.child ![28,28,1] 12
def p28s116_13 : AnchorState := p28s116.child ![28,28,1] 13
def p28s116_14 : AnchorState := p28s116.child ![28,28,1] 14
def p28s116_15 : AnchorState := p28s116.child ![28,28,1] 15
def p28s116_16 : AnchorState := p28s116.child ![28,28,1] 16
def p28s116_17 : AnchorState := p28s116.child ![28,28,1] 17
def p28s116_18 : AnchorState := p28s116.child ![28,28,1] 18
def p28s116_0_0 : AnchorState := p28s116_0.child ![28,28,1] 0
def p28s116_1_1 : AnchorState := p28s116_1.child ![28,28,1] 1
def p28s116_1_3 : AnchorState := p28s116_1.child ![28,28,1] 3
def p28s116_1_7 : AnchorState := p28s116_1.child ![28,28,1] 7
def p28s116_2_4 : AnchorState := p28s116_2.child ![28,28,1] 4
def p28s116_3_0 : AnchorState := p28s116_3.child ![28,28,1] 0
def p28s116_3_1 : AnchorState := p28s116_3.child ![28,28,1] 1
def p28s116_3_3 : AnchorState := p28s116_3.child ![28,28,1] 3
def p28s116_5_0 : AnchorState := p28s116_5.child ![28,28,1] 0
def p28s116_5_2 : AnchorState := p28s116_5.child ![28,28,1] 2
def p28s116_9_0 : AnchorState := p28s116_9.child ![28,28,1] 0
def p28s116_11_1 : AnchorState := p28s116_11.child ![28,28,1] 1
end AstraSquares.Exact

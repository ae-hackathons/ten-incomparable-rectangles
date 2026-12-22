import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s115R : List Shape := [(1,1,26),(1,2,22),(1,3,20),(1,4,19),(1,5,18),(1,6,17),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s115 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s115R⟩
def p28s115_0 : AnchorState := p28s115.child ![28,28,1] 0
def p28s115_1 : AnchorState := p28s115.child ![28,28,1] 1
def p28s115_2 : AnchorState := p28s115.child ![28,28,1] 2
def p28s115_3 : AnchorState := p28s115.child ![28,28,1] 3
def p28s115_5 : AnchorState := p28s115.child ![28,28,1] 5
def p28s115_6 : AnchorState := p28s115.child ![28,28,1] 6
def p28s115_7 : AnchorState := p28s115.child ![28,28,1] 7
def p28s115_8 : AnchorState := p28s115.child ![28,28,1] 8
def p28s115_9 : AnchorState := p28s115.child ![28,28,1] 9
def p28s115_10 : AnchorState := p28s115.child ![28,28,1] 10
def p28s115_11 : AnchorState := p28s115.child ![28,28,1] 11
def p28s115_12 : AnchorState := p28s115.child ![28,28,1] 12
def p28s115_13 : AnchorState := p28s115.child ![28,28,1] 13
def p28s115_14 : AnchorState := p28s115.child ![28,28,1] 14
def p28s115_15 : AnchorState := p28s115.child ![28,28,1] 15
def p28s115_16 : AnchorState := p28s115.child ![28,28,1] 16
def p28s115_17 : AnchorState := p28s115.child ![28,28,1] 17
def p28s115_18 : AnchorState := p28s115.child ![28,28,1] 18
def p28s115_0_0 : AnchorState := p28s115_0.child ![28,28,1] 0
def p28s115_1_1 : AnchorState := p28s115_1.child ![28,28,1] 1
def p28s115_1_3 : AnchorState := p28s115_1.child ![28,28,1] 3
def p28s115_1_7 : AnchorState := p28s115_1.child ![28,28,1] 7
def p28s115_2_4 : AnchorState := p28s115_2.child ![28,28,1] 4
def p28s115_3_0 : AnchorState := p28s115_3.child ![28,28,1] 0
def p28s115_3_1 : AnchorState := p28s115_3.child ![28,28,1] 1
def p28s115_3_3 : AnchorState := p28s115_3.child ![28,28,1] 3
def p28s115_3_5 : AnchorState := p28s115_3.child ![28,28,1] 5
def p28s115_5_0 : AnchorState := p28s115_5.child ![28,28,1] 0
def p28s115_5_2 : AnchorState := p28s115_5.child ![28,28,1] 2
def p28s115_7_2 : AnchorState := p28s115_7.child ![28,28,1] 2
def p28s115_9_0 : AnchorState := p28s115_9.child ![28,28,1] 0
def p28s115_11_1 : AnchorState := p28s115_11.child ![28,28,1] 1
end AstraSquares.Exact

import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s55R : List Shape := [(1,1,27),(1,2,26),(1,3,22),(1,4,21),(1,5,17),(1,6,14),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s55 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s55R⟩
def p28s55_1 : AnchorState := p28s55.child ![28,28,1] 1
def p28s55_3 : AnchorState := p28s55.child ![28,28,1] 3
def p28s55_5 : AnchorState := p28s55.child ![28,28,1] 5
def p28s55_7 : AnchorState := p28s55.child ![28,28,1] 7
def p28s55_9 : AnchorState := p28s55.child ![28,28,1] 9
def p28s55_10 : AnchorState := p28s55.child ![28,28,1] 10
def p28s55_11 : AnchorState := p28s55.child ![28,28,1] 11
def p28s55_12 : AnchorState := p28s55.child ![28,28,1] 12
def p28s55_13 : AnchorState := p28s55.child ![28,28,1] 13
def p28s55_14 : AnchorState := p28s55.child ![28,28,1] 14
def p28s55_15 : AnchorState := p28s55.child ![28,28,1] 15
def p28s55_16 : AnchorState := p28s55.child ![28,28,1] 16
def p28s55_17 : AnchorState := p28s55.child ![28,28,1] 17
def p28s55_18 : AnchorState := p28s55.child ![28,28,1] 18
def p28s55_1_1 : AnchorState := p28s55_1.child ![28,28,1] 1
def p28s55_1_3 : AnchorState := p28s55_1.child ![28,28,1] 3
def p28s55_3_0 : AnchorState := p28s55_3.child ![28,28,1] 0
def p28s55_3_2 : AnchorState := p28s55_3.child ![28,28,1] 2
def p28s55_3_4 : AnchorState := p28s55_3.child ![28,28,1] 4
def p28s55_5_0 : AnchorState := p28s55_5.child ![28,28,1] 0
def p28s55_5_1 : AnchorState := p28s55_5.child ![28,28,1] 1
def p28s55_7_1 : AnchorState := p28s55_7.child ![28,28,1] 1
end AstraSquares.Exact

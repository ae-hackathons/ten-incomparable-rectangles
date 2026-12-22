import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s78R : List Shape := [(1,1,27),(1,2,23),(1,3,22),(1,4,21),(1,5,17),(1,6,15),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s78 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s78R⟩
def p28s78_1 : AnchorState := p28s78.child ![28,28,1] 1
def p28s78_3 : AnchorState := p28s78.child ![28,28,1] 3
def p28s78_5 : AnchorState := p28s78.child ![28,28,1] 5
def p28s78_7 : AnchorState := p28s78.child ![28,28,1] 7
def p28s78_8 : AnchorState := p28s78.child ![28,28,1] 8
def p28s78_9 : AnchorState := p28s78.child ![28,28,1] 9
def p28s78_10 : AnchorState := p28s78.child ![28,28,1] 10
def p28s78_11 : AnchorState := p28s78.child ![28,28,1] 11
def p28s78_12 : AnchorState := p28s78.child ![28,28,1] 12
def p28s78_13 : AnchorState := p28s78.child ![28,28,1] 13
def p28s78_14 : AnchorState := p28s78.child ![28,28,1] 14
def p28s78_15 : AnchorState := p28s78.child ![28,28,1] 15
def p28s78_16 : AnchorState := p28s78.child ![28,28,1] 16
def p28s78_17 : AnchorState := p28s78.child ![28,28,1] 17
def p28s78_18 : AnchorState := p28s78.child ![28,28,1] 18
def p28s78_1_1 : AnchorState := p28s78_1.child ![28,28,1] 1
def p28s78_1_3 : AnchorState := p28s78_1.child ![28,28,1] 3
def p28s78_1_5 : AnchorState := p28s78_1.child ![28,28,1] 5
def p28s78_3_0 : AnchorState := p28s78_3.child ![28,28,1] 0
def p28s78_3_2 : AnchorState := p28s78_3.child ![28,28,1] 2
def p28s78_5_0 : AnchorState := p28s78_5.child ![28,28,1] 0
def p28s78_5_2 : AnchorState := p28s78_5.child ![28,28,1] 2
def p28s78_7_0 : AnchorState := p28s78_7.child ![28,28,1] 0
end AstraSquares.Exact

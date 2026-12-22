import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s83R : List Shape := [(1,1,27),(1,2,23),(1,3,21),(1,4,17),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,10,10)]
def p28s83 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s83R⟩
def p28s83_1 : AnchorState := p28s83.child ![28,28,1] 1
def p28s83_3 : AnchorState := p28s83.child ![28,28,1] 3
def p28s83_5 : AnchorState := p28s83.child ![28,28,1] 5
def p28s83_6 : AnchorState := p28s83.child ![28,28,1] 6
def p28s83_7 : AnchorState := p28s83.child ![28,28,1] 7
def p28s83_8 : AnchorState := p28s83.child ![28,28,1] 8
def p28s83_9 : AnchorState := p28s83.child ![28,28,1] 9
def p28s83_10 : AnchorState := p28s83.child ![28,28,1] 10
def p28s83_11 : AnchorState := p28s83.child ![28,28,1] 11
def p28s83_12 : AnchorState := p28s83.child ![28,28,1] 12
def p28s83_13 : AnchorState := p28s83.child ![28,28,1] 13
def p28s83_14 : AnchorState := p28s83.child ![28,28,1] 14
def p28s83_15 : AnchorState := p28s83.child ![28,28,1] 15
def p28s83_16 : AnchorState := p28s83.child ![28,28,1] 16
def p28s83_17 : AnchorState := p28s83.child ![28,28,1] 17
def p28s83_18 : AnchorState := p28s83.child ![28,28,1] 18
def p28s83_1_1 : AnchorState := p28s83_1.child ![28,28,1] 1
def p28s83_1_3 : AnchorState := p28s83_1.child ![28,28,1] 3
def p28s83_1_5 : AnchorState := p28s83_1.child ![28,28,1] 5
def p28s83_3_0 : AnchorState := p28s83_3.child ![28,28,1] 0
def p28s83_3_2 : AnchorState := p28s83_3.child ![28,28,1] 2
def p28s83_5_0 : AnchorState := p28s83_5.child ![28,28,1] 0
def p28s83_5_2 : AnchorState := p28s83_5.child ![28,28,1] 2
def p28s83_7_0 : AnchorState := p28s83_7.child ![28,28,1] 0
end AstraSquares.Exact

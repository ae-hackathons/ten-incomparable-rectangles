import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s118R : List Shape := [(1,1,26),(1,2,21),(1,3,20),(1,4,19),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,10,10)]
def p28s118 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s118R⟩
def p28s118_0 : AnchorState := p28s118.child ![28,28,1] 0
def p28s118_1 : AnchorState := p28s118.child ![28,28,1] 1
def p28s118_2 : AnchorState := p28s118.child ![28,28,1] 2
def p28s118_3 : AnchorState := p28s118.child ![28,28,1] 3
def p28s118_5 : AnchorState := p28s118.child ![28,28,1] 5
def p28s118_6 : AnchorState := p28s118.child ![28,28,1] 6
def p28s118_7 : AnchorState := p28s118.child ![28,28,1] 7
def p28s118_8 : AnchorState := p28s118.child ![28,28,1] 8
def p28s118_9 : AnchorState := p28s118.child ![28,28,1] 9
def p28s118_10 : AnchorState := p28s118.child ![28,28,1] 10
def p28s118_11 : AnchorState := p28s118.child ![28,28,1] 11
def p28s118_12 : AnchorState := p28s118.child ![28,28,1] 12
def p28s118_13 : AnchorState := p28s118.child ![28,28,1] 13
def p28s118_14 : AnchorState := p28s118.child ![28,28,1] 14
def p28s118_15 : AnchorState := p28s118.child ![28,28,1] 15
def p28s118_16 : AnchorState := p28s118.child ![28,28,1] 16
def p28s118_17 : AnchorState := p28s118.child ![28,28,1] 17
def p28s118_18 : AnchorState := p28s118.child ![28,28,1] 18
def p28s118_0_0 : AnchorState := p28s118_0.child ![28,28,1] 0
def p28s118_1_1 : AnchorState := p28s118_1.child ![28,28,1] 1
def p28s118_1_3 : AnchorState := p28s118_1.child ![28,28,1] 3
def p28s118_1_7 : AnchorState := p28s118_1.child ![28,28,1] 7
def p28s118_3_0 : AnchorState := p28s118_3.child ![28,28,1] 0
def p28s118_3_1 : AnchorState := p28s118_3.child ![28,28,1] 1
def p28s118_3_3 : AnchorState := p28s118_3.child ![28,28,1] 3
def p28s118_5_0 : AnchorState := p28s118_5.child ![28,28,1] 0
def p28s118_5_2 : AnchorState := p28s118_5.child ![28,28,1] 2
def p28s118_9_0 : AnchorState := p28s118_9.child ![28,28,1] 0
end AstraSquares.Exact

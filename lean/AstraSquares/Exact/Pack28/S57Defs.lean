import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s57R : List Shape := [(1,1,27),(1,2,26),(1,3,22),(1,4,18),(1,5,17),(1,6,16),(1,7,13),(1,8,12),(1,9,11),(1,10,10)]
def p28s57 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s57R⟩
def p28s57_1 : AnchorState := p28s57.child ![28,28,1] 1
def p28s57_3 : AnchorState := p28s57.child ![28,28,1] 3
def p28s57_5 : AnchorState := p28s57.child ![28,28,1] 5
def p28s57_7 : AnchorState := p28s57.child ![28,28,1] 7
def p28s57_9 : AnchorState := p28s57.child ![28,28,1] 9
def p28s57_10 : AnchorState := p28s57.child ![28,28,1] 10
def p28s57_11 : AnchorState := p28s57.child ![28,28,1] 11
def p28s57_12 : AnchorState := p28s57.child ![28,28,1] 12
def p28s57_13 : AnchorState := p28s57.child ![28,28,1] 13
def p28s57_14 : AnchorState := p28s57.child ![28,28,1] 14
def p28s57_15 : AnchorState := p28s57.child ![28,28,1] 15
def p28s57_16 : AnchorState := p28s57.child ![28,28,1] 16
def p28s57_17 : AnchorState := p28s57.child ![28,28,1] 17
def p28s57_18 : AnchorState := p28s57.child ![28,28,1] 18
def p28s57_1_1 : AnchorState := p28s57_1.child ![28,28,1] 1
def p28s57_1_3 : AnchorState := p28s57_1.child ![28,28,1] 3
def p28s57_3_0 : AnchorState := p28s57_3.child ![28,28,1] 0
def p28s57_3_2 : AnchorState := p28s57_3.child ![28,28,1] 2
def p28s57_5_0 : AnchorState := p28s57_5.child ![28,28,1] 0
def p28s57_5_1 : AnchorState := p28s57_5.child ![28,28,1] 1
end AstraSquares.Exact

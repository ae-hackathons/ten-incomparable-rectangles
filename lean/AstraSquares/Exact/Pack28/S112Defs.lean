import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s112R : List Shape := [(1,1,26),(1,2,23),(1,3,18),(1,4,17),(1,5,16),(1,6,15),(1,7,14),(1,8,13),(1,9,12),(1,10,11)]
def p28s112 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s112R⟩
def p28s112_0 : AnchorState := p28s112.child ![28,28,1] 0
def p28s112_1 : AnchorState := p28s112.child ![28,28,1] 1
def p28s112_2 : AnchorState := p28s112.child ![28,28,1] 2
def p28s112_3 : AnchorState := p28s112.child ![28,28,1] 3
def p28s112_4 : AnchorState := p28s112.child ![28,28,1] 4
def p28s112_5 : AnchorState := p28s112.child ![28,28,1] 5
def p28s112_6 : AnchorState := p28s112.child ![28,28,1] 6
def p28s112_7 : AnchorState := p28s112.child ![28,28,1] 7
def p28s112_8 : AnchorState := p28s112.child ![28,28,1] 8
def p28s112_9 : AnchorState := p28s112.child ![28,28,1] 9
def p28s112_10 : AnchorState := p28s112.child ![28,28,1] 10
def p28s112_11 : AnchorState := p28s112.child ![28,28,1] 11
def p28s112_12 : AnchorState := p28s112.child ![28,28,1] 12
def p28s112_13 : AnchorState := p28s112.child ![28,28,1] 13
def p28s112_14 : AnchorState := p28s112.child ![28,28,1] 14
def p28s112_15 : AnchorState := p28s112.child ![28,28,1] 15
def p28s112_16 : AnchorState := p28s112.child ![28,28,1] 16
def p28s112_17 : AnchorState := p28s112.child ![28,28,1] 17
def p28s112_18 : AnchorState := p28s112.child ![28,28,1] 18
def p28s112_19 : AnchorState := p28s112.child ![28,28,1] 19
def p28s112_0_0 : AnchorState := p28s112_0.child ![28,28,1] 0
def p28s112_1_1 : AnchorState := p28s112_1.child ![28,28,1] 1
def p28s112_1_3 : AnchorState := p28s112_1.child ![28,28,1] 3
def p28s112_1_5 : AnchorState := p28s112_1.child ![28,28,1] 5
def p28s112_1_7 : AnchorState := p28s112_1.child ![28,28,1] 7
def p28s112_2_3 : AnchorState := p28s112_2.child ![28,28,1] 3
def p28s112_3_0 : AnchorState := p28s112_3.child ![28,28,1] 0
def p28s112_3_1 : AnchorState := p28s112_3.child ![28,28,1] 1
def p28s112_3_3 : AnchorState := p28s112_3.child ![28,28,1] 3
def p28s112_3_7 : AnchorState := p28s112_3.child ![28,28,1] 7
def p28s112_5_0 : AnchorState := p28s112_5.child ![28,28,1] 0
def p28s112_5_2 : AnchorState := p28s112_5.child ![28,28,1] 2
def p28s112_7_0 : AnchorState := p28s112_7.child ![28,28,1] 0
def p28s112_9_0 : AnchorState := p28s112_9.child ![28,28,1] 0
def p28s112_9_1 : AnchorState := p28s112_9.child ![28,28,1] 1
end AstraSquares.Exact

import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s144R : List Shape := [(1,1,24),(1,2,23),(1,3,22),(1,4,18),(1,5,17),(1,6,15),(1,7,14),(1,8,13),(1,9,11),(1,10,10)]
def p28s144 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s144R⟩
def p28s144_0 : AnchorState := p28s144.child ![28,28,1] 0
def p28s144_1 : AnchorState := p28s144.child ![28,28,1] 1
def p28s144_2 : AnchorState := p28s144.child ![28,28,1] 2
def p28s144_3 : AnchorState := p28s144.child ![28,28,1] 3
def p28s144_4 : AnchorState := p28s144.child ![28,28,1] 4
def p28s144_5 : AnchorState := p28s144.child ![28,28,1] 5
def p28s144_6 : AnchorState := p28s144.child ![28,28,1] 6
def p28s144_7 : AnchorState := p28s144.child ![28,28,1] 7
def p28s144_8 : AnchorState := p28s144.child ![28,28,1] 8
def p28s144_9 : AnchorState := p28s144.child ![28,28,1] 9
def p28s144_10 : AnchorState := p28s144.child ![28,28,1] 10
def p28s144_11 : AnchorState := p28s144.child ![28,28,1] 11
def p28s144_13 : AnchorState := p28s144.child ![28,28,1] 13
def p28s144_14 : AnchorState := p28s144.child ![28,28,1] 14
def p28s144_15 : AnchorState := p28s144.child ![28,28,1] 15
def p28s144_16 : AnchorState := p28s144.child ![28,28,1] 16
def p28s144_17 : AnchorState := p28s144.child ![28,28,1] 17
def p28s144_18 : AnchorState := p28s144.child ![28,28,1] 18
def p28s144_0_2 : AnchorState := p28s144_0.child ![28,28,1] 2
def p28s144_1_1 : AnchorState := p28s144_1.child ![28,28,1] 1
def p28s144_1_3 : AnchorState := p28s144_1.child ![28,28,1] 3
def p28s144_1_5 : AnchorState := p28s144_1.child ![28,28,1] 5
def p28s144_1_7 : AnchorState := p28s144_1.child ![28,28,1] 7
def p28s144_2_3 : AnchorState := p28s144_2.child ![28,28,1] 3
def p28s144_3_1 : AnchorState := p28s144_3.child ![28,28,1] 1
def p28s144_3_3 : AnchorState := p28s144_3.child ![28,28,1] 3
def p28s144_4_4 : AnchorState := p28s144_4.child ![28,28,1] 4
def p28s144_5_1 : AnchorState := p28s144_5.child ![28,28,1] 1
def p28s144_5_3 : AnchorState := p28s144_5.child ![28,28,1] 3
def p28s144_7_0 : AnchorState := p28s144_7.child ![28,28,1] 0
def p28s144_7_1 : AnchorState := p28s144_7.child ![28,28,1] 1
def p28s144_9_0 : AnchorState := p28s144_9.child ![28,28,1] 0
def p28s144_9_1 : AnchorState := p28s144_9.child ![28,28,1] 1
def p28s144_11_2 : AnchorState := p28s144_11.child ![28,28,1] 2
end AstraSquares.Exact

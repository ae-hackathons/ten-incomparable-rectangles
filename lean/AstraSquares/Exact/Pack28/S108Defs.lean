import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s108R : List Shape := [(1,1,26),(1,2,23),(1,3,22),(1,4,18),(1,5,17),(1,6,16),(1,7,14),(1,8,12),(1,9,11),(1,10,10)]
def p28s108 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s108R⟩
def p28s108_0 : AnchorState := p28s108.child ![28,28,1] 0
def p28s108_1 : AnchorState := p28s108.child ![28,28,1] 1
def p28s108_2 : AnchorState := p28s108.child ![28,28,1] 2
def p28s108_3 : AnchorState := p28s108.child ![28,28,1] 3
def p28s108_5 : AnchorState := p28s108.child ![28,28,1] 5
def p28s108_6 : AnchorState := p28s108.child ![28,28,1] 6
def p28s108_7 : AnchorState := p28s108.child ![28,28,1] 7
def p28s108_8 : AnchorState := p28s108.child ![28,28,1] 8
def p28s108_9 : AnchorState := p28s108.child ![28,28,1] 9
def p28s108_11 : AnchorState := p28s108.child ![28,28,1] 11
def p28s108_13 : AnchorState := p28s108.child ![28,28,1] 13
def p28s108_14 : AnchorState := p28s108.child ![28,28,1] 14
def p28s108_15 : AnchorState := p28s108.child ![28,28,1] 15
def p28s108_16 : AnchorState := p28s108.child ![28,28,1] 16
def p28s108_17 : AnchorState := p28s108.child ![28,28,1] 17
def p28s108_18 : AnchorState := p28s108.child ![28,28,1] 18
def p28s108_0_0 : AnchorState := p28s108_0.child ![28,28,1] 0
def p28s108_1_1 : AnchorState := p28s108_1.child ![28,28,1] 1
def p28s108_1_3 : AnchorState := p28s108_1.child ![28,28,1] 3
def p28s108_1_5 : AnchorState := p28s108_1.child ![28,28,1] 5
def p28s108_1_7 : AnchorState := p28s108_1.child ![28,28,1] 7
def p28s108_2_3 : AnchorState := p28s108_2.child ![28,28,1] 3
def p28s108_3_0 : AnchorState := p28s108_3.child ![28,28,1] 0
def p28s108_3_1 : AnchorState := p28s108_3.child ![28,28,1] 1
def p28s108_3_3 : AnchorState := p28s108_3.child ![28,28,1] 3
def p28s108_5_0 : AnchorState := p28s108_5.child ![28,28,1] 0
def p28s108_5_2 : AnchorState := p28s108_5.child ![28,28,1] 2
def p28s108_7_0 : AnchorState := p28s108_7.child ![28,28,1] 0
def p28s108_9_0 : AnchorState := p28s108_9.child ![28,28,1] 0
def p28s108_9_1 : AnchorState := p28s108_9.child ![28,28,1] 1
end AstraSquares.Exact

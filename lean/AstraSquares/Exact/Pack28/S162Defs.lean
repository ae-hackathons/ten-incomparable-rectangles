import AstraSquares.Exact.RangeSplit
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
def p28s162R : List Shape := [(1,1,23),(1,2,22),(1,3,20),(1,4,19),(1,5,17),(1,6,16),(1,7,15),(1,8,12),(1,9,11),(1,10,10)]
def p28s162 : AnchorState := ⟨2^(28*28)-1, anchorPieces ![28,28,1] p28s162R⟩
def p28s162_0 : AnchorState := p28s162.child ![28,28,1] 0
def p28s162_1 : AnchorState := p28s162.child ![28,28,1] 1
def p28s162_2 : AnchorState := p28s162.child ![28,28,1] 2
def p28s162_3 : AnchorState := p28s162.child ![28,28,1] 3
def p28s162_4 : AnchorState := p28s162.child ![28,28,1] 4
def p28s162_5 : AnchorState := p28s162.child ![28,28,1] 5
def p28s162_6 : AnchorState := p28s162.child ![28,28,1] 6
def p28s162_7 : AnchorState := p28s162.child ![28,28,1] 7
def p28s162_8 : AnchorState := p28s162.child ![28,28,1] 8
def p28s162_9 : AnchorState := p28s162.child ![28,28,1] 9
def p28s162_10 : AnchorState := p28s162.child ![28,28,1] 10
def p28s162_11 : AnchorState := p28s162.child ![28,28,1] 11
def p28s162_12 : AnchorState := p28s162.child ![28,28,1] 12
def p28s162_13 : AnchorState := p28s162.child ![28,28,1] 13
def p28s162_14 : AnchorState := p28s162.child ![28,28,1] 14
def p28s162_15 : AnchorState := p28s162.child ![28,28,1] 15
def p28s162_16 : AnchorState := p28s162.child ![28,28,1] 16
def p28s162_17 : AnchorState := p28s162.child ![28,28,1] 17
def p28s162_18 : AnchorState := p28s162.child ![28,28,1] 18
def p28s162_0_3 : AnchorState := p28s162_0.child ![28,28,1] 3
def p28s162_1_1 : AnchorState := p28s162_1.child ![28,28,1] 1
def p28s162_1_3 : AnchorState := p28s162_1.child ![28,28,1] 3
def p28s162_1_5 : AnchorState := p28s162_1.child ![28,28,1] 5
def p28s162_1_7 : AnchorState := p28s162_1.child ![28,28,1] 7
def p28s162_3_1 : AnchorState := p28s162_3.child ![28,28,1] 1
def p28s162_3_3 : AnchorState := p28s162_3.child ![28,28,1] 3
def p28s162_3_9 : AnchorState := p28s162_3.child ![28,28,1] 9
def p28s162_5_1 : AnchorState := p28s162_5.child ![28,28,1] 1
def p28s162_5_3 : AnchorState := p28s162_5.child ![28,28,1] 3
def p28s162_7_1 : AnchorState := p28s162_7.child ![28,28,1] 1
def p28s162_9_0 : AnchorState := p28s162_9.child ![28,28,1] 0
def p28s162_9_1 : AnchorState := p28s162_9.child ![28,28,1] 1
def p28s162_11_2 : AnchorState := p28s162_11.child ![28,28,1] 2
end AstraSquares.Exact

// A user-defined operator named with a math symbol, used infix.
//
// Parser2 accepts it as Expr.Binary. Weeder2 crashes on this operator in v0.80.0;
// v0.81.0 handles NameMath explicitly and weeds it successfully.
def ⊆(x: Bool, y: Bool): Bool = x and y

def testInfix(): Bool = true ⊆ false

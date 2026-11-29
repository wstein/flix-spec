# Flix v0.81.0 parser migration

The parser reports `MissingBinaryOperator` directly, retaining the synthetic
`OperatorError` for recovery. `IllegalEnum`, `IllegalOperationTypeParams` and
`IllegalEffectfulOperation` now belong to `ParseError` rather than
`WeederError`. The fixture contract remains limited to Lexer and Parser2.

The release compiler accepts the tested `Read[r]` and `Write[r]` effects,
`Global` region type and `Static` region value. A separate `Heap` effect name
is unresolved in the tested compiler environment. These observations do not
establish that every region or effect program type-checks.

A reference to a module `val` still reaches an internal compiler exception:
`val type-checking is not yet implemented`. Parser acceptance is not a claim
of successful compilation. The `@NoSubEff` fixture records its parser shape;
it does not assert the annotation's type-checking behavior.

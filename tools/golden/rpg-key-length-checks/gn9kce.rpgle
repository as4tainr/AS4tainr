**FREE
// RNF7078: CHAIN(E) with the key field's 3 digits
ctl-opt dftactgrp(*no);
dcl-f GN58PF keyed;
chain(e) 001 GN58PF;
*inlr = *on;

**FREE
// RNF7078 for SETGT with a key literal of another length
// than the first key field (ORD zoned 3,0): only CHAIN and SETLL were
// captured before (tools/golden/rpg-key-length-checks.txt).
ctl-opt dftactgrp(*no);
dcl-f GN58PF keyed usage(*update:*delete);
setgt 1 GN58PF;
*inlr = *on;

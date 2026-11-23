**FREE
// RNF7078: a packed(3:0) field for a zoned 3,0 key
ctl-opt dftactgrp(*no);
dcl-f GN58PF keyed;
dcl-s k packed(3:0) inz(1);
setll k GN58PF;
*inlr = *on;

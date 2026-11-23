**FREE
// %DATE of a packed(7:0) field, no format
ctl-opt dftactgrp(*no);
dcl-s n packed(7:0) inz(2026131);
dcl-s d date;

d = %date(n);
*inlr = *on;

**FREE
// A duration before the timestamp it changes
ctl-opt dftactgrp(*no);
dcl-s z1 timestamp inz(z'2026-01-31-09.15.00.000000');
dcl-s z2 timestamp;

z2 = %days(1) + z1;
*inlr = *on;

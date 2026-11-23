**FREE
// A duration before the time it changes
ctl-opt dftactgrp(*no);
dcl-s t1 time inz(t'09.15.00');
dcl-s t2 time;

t2 = %hours(1) + t1;
*inlr = *on;

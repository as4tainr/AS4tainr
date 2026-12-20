**FREE
// %DATE of a 9-character literal, no format
ctl-opt dftactgrp(*no);
dcl-s d date;

d = %date('2026-1-31');
*inlr = *on;

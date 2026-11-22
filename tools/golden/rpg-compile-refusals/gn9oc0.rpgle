**FREE
// %OCCUR set to 0
ctl-opt dftactgrp(*no);
dcl-ds rec occurs(3);
  f char(2);
end-ds;

%occur(rec) = 0;
*inlr = *on;

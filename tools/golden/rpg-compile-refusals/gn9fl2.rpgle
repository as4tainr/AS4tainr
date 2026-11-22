**FREE
// A FOR limit: the quotient of two integer fields
ctl-opt dftactgrp(*no);
dcl-s i int(10);
dcl-s c int(10) inz(10);
dcl-s k int(10);

for i = 0 to c / 2;
  k += 1;
endfor;
say(%char(k));
*inlr = *on;

// Write one line to gn1.out in the job's current directory (DSPLY under
// `system` goes to QSYSOPR, a queue PUB400 users share).
dcl-proc say;
  dcl-pi *n;
    text varchar(200) const;
  end-pi;
  dcl-s wbuf varchar(200);
  wbuf = text;
  exec sql call qsys2.ifs_write_utf8(path_name => 'gn1.out', line => :wbuf,
                                     overwrite => 'APPEND', end_of_line => 'LF');
end-proc;

**FREE
// %DATE of a packed(8:0) field, no format
ctl-opt dftactgrp(*no);
dcl-s n packed(8:0) inz(20260131);
dcl-s d date;

d = %date(n);
say(%char(d));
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

**FREE
// DIM(*AUTO) and DIM(*VAR) arrays: *NEXT past the dimension, %ELEM
// set past the dimension and negative (variables, so the compiler cannot
// refuse them)
ctl-opt dftactgrp(*no);
dcl-s au int(10) dim(*auto:3);
dcl-s va char(3) dim(*var:4);
dcl-s k4 int(10) inz(4);
dcl-s m1 int(10) inz(-1);

au(*next) = 1;
au(*next) = 2;
au(*next) = 3;
monitor;
  au(*next) = 4;
  say('NEXT4 ' + %char(%elem(au)));
on-error;
  say('NEXT4 ERR ' + %char(%status) + ' ' + %char(%elem(au)));
endmon;
monitor;
  %elem(au) = k4;
  say('AUTOSET4 ' + %char(%elem(au)));
on-error;
  say('AUTOSET4 ERR ' + %char(%status) + ' ' + %char(%elem(au)));
endmon;
monitor;
  %elem(au) = m1;
  say('AUTONEG ' + %char(%elem(au)));
on-error;
  say('AUTONEG ERR ' + %char(%status) + ' ' + %char(%elem(au)));
endmon;
monitor;
  %elem(va) = m1;
  say('VARNEG ' + %char(%elem(va)));
on-error;
  say('VARNEG ERR ' + %char(%status) + ' ' + %char(%elem(va)));
endmon;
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

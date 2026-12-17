**FREE
// docs/fidelity-gaps.md ("DATE / TIME constants", "DTAARA and INZ
// special values", DECEDIT): *DATE, UDATE, *YEAR, UDAY as numbers, the
// job's date format, INZ(*SYS), INZ(*JOB), INZ(*USER) on a procedure's
// local fields, and edit codes under DECEDIT(',').
ctl-opt dftactgrp(*no) decedit(',');
dcl-s line varchar(200);
dcl-s dfmt char(4);
dcl-s amt packed(9:2) inz(-1234.56);
say('J ' + %char(%date()) + ' ' + %char(%time()));
say('D ' + %char(*date) + ' ' + %char(udate) + ' ' + %char(*year) + ' ' + %char(uday));
say('E ' + %editc(amt : 'J') + '|' + %editc(amt : '1') + '|' + %editc(amt : 'L') + '|' + %char(amt));
say('L ' + local());
*inlr = *on;

dcl-proc local;
  dcl-pi *n varchar(80);
  end-pi;
  dcl-s s date inz(*sys);
  dcl-s j date inz(*job);
  dcl-s u char(10) inz(*user);
  return %char(s : *iso) + ' ' + %char(j : *iso) + ' ' + %trimr(u);
end-proc;

dcl-proc say;
  dcl-pi *n;
    text varchar(200) const;
  end-pi;
  dcl-s wbuf varchar(200);
  wbuf = text;
  exec sql call qsys2.ifs_write_utf8(path_name => 'gn1.out', line => :wbuf,
                                     overwrite => 'APPEND', end_of_line => 'LF');
end-proc;

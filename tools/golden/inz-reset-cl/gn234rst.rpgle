**FREE
// docs/fidelity-gaps.md ("RESET"): what RESET restores for fields
// *INZSR assigned, a field with INZ and none, a data structure subfield,
// and a procedure's local field.
ctl-opt dftactgrp(*no);
dcl-s a packed(5:0) inz(1);
dcl-s b char(5) inz('init');
dcl-s c packed(5:0);
dcl-ds d;
  d1 char(3) inz('ddd');
  d2 packed(3:0);
end-ds;
dcl-s line varchar(200);
a = 7;
b = 'chg';
c = 9;
d1 = 'xyz';
d2 = 5;
reset a;
reset b;
reset c;
reset d;
line = %char(a) + '|' + %trimr(b) + '|' + %char(c) + '|' + d1 + '|' + %char(d2);
say('R1 ' + line);
d1 = 'qqq';
d2 = 8;
reset d;
say('R2 ' + d1 + '|' + %char(d2));
say('R3 ' + local());
*inlr = *on;

begsr *inzsr;
  a = 2;
  b = 'inzsr';
  d2 = 3;
endsr;

dcl-proc local;
  dcl-pi *n varchar(40);
  end-pi;
  dcl-s l packed(3:0) inz(4);
  l = 6;
  reset l;
  return %char(l);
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

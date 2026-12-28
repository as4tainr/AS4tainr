**FREE
// Calls the external procedures SETP and GETP (service program GNHPSRV)
// with EXEC SQL CALL, in one job: does GETP still reach the storage SETP
// allocated? PARM('S' lib) calls SETP then GETP, PARM('G' lib) GETP only.
ctl-opt dftactgrp(*no);
dcl-pi *n;
  what char(1);
  lib char(10);
end-pi;
dcl-s v char(5);
dcl-s stmt varchar(100);
exec sql set option commit = *none;
if what = 'S';
  v = 'HELLO';
  stmt = 'CALL ' + %trim(lib) + '/GNSETP(?)';
  exec sql prepare s1 from :stmt;
  exec sql execute s1 using :v;
  say('SETP ' + %char(sqlcode));
endif;
v = 'xxxxx';
stmt = 'CALL ' + %trim(lib) + '/GNGETP(?)';
exec sql prepare s2 from :stmt;
exec sql execute s2 using :v;
say('GETP ' + %char(sqlcode) + ' [' + v + ']');
*inlr = *on;
dcl-proc say;
  dcl-pi *n;
    text varchar(200) const;
  end-pi;
  dcl-s wbuf varchar(200);
  wbuf = text;
  exec sql call qsys2.ifs_write_utf8(path_name => 'gn1.out', line => :wbuf,
                                     overwrite => 'APPEND', end_of_line => 'LF');
end-proc;

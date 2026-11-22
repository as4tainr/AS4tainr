**FREE
// Host variables named like SQL words that open a block (BEGIN, CASE),
// one a subfield of a qualified data structure, in embedded statements
// that end at their ';'; then a VALUES INTO after them.
// Captured on PUB400 (tools/golden/sql-host-variable-names.txt nhv_run).
ctl-opt dftactgrp(*no);
dcl-s begin int(10);
dcl-ds d qualified;
  case int(10);
end-ds;
dcl-s n int(10);
exec sql set option commit = *none;
exec sql values 7 into :begin;
say('BEGIN ' + %char(sqlcode) + ' ' + %char(begin));
exec sql values :begin + 1 into :d.case;
say('CASE ' + %char(sqlcode) + ' ' + %char(d.case));
exec sql values :d.case * 2 into :n;
say('N ' + %char(sqlcode) + ' ' + %char(n));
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

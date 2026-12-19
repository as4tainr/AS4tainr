**FREE
// An SQL procedure's SMALLINT, INTEGER, BIGINT and DECIMAL(7,2)
// variables in CHAR, and a VARCHAR variable set to CHAR of the INTEGER
// one, returned in an OUT VARCHAR parameter. Unqualified names go to the
// library given by DFTRDBCOL. Captured on PUB400
// (tools/golden/sql-char-in-procedure-types.txt npv_run).
ctl-opt dftactgrp(*no);
dcl-s b varchar(120);
exec sql set option commit = *none;
exec sql create or replace procedure GNCHPL (out b varchar(120))
  language sql
  begin
    declare i smallint default -21;
    declare j int default -21;
    declare k bigint default -21;
    declare d decimal(7, 2) default -2.5;
    declare v varchar(20);
    set v = char(j);
    set b = '[' concat char(i) concat '][' concat char(j) concat ']['
      concat char(k) concat '][' concat char(d) concat '][' concat v
      concat '] ' concat char(length(v));
  end;
say('CREATE ' + %char(sqlcode));
exec sql call GNCHPL(:b);
say('CALL ' + %char(sqlcode) + ' ' + b);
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

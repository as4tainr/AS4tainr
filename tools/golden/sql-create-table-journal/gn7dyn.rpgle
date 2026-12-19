**FREE
// CREATE TABLE in a library with no journal QSQJRN, made three ways:
// static in QTEMP, PREPARE and EXECUTE, and EXECUTE IMMEDIATE (the
// library is the program's parameter); SQLCODE and SQLSTATE of each.
// Captured on PUB400 (tools/golden/sql-create-table-journal.txt n7d_run).
ctl-opt dftactgrp(*no);
dcl-pi *n;
  lib char(10);
end-pi;
dcl-s stmt varchar(200);
exec sql set option commit = *none;
exec sql drop table qtemp/gn7q;
exec sql create table qtemp/gn7q (a int not null);
say('QTEMP ' + %char(sqlcode) + ' ' + sqlstate);
stmt = 'drop table ' + %trim(lib) + '/gn7p';
exec sql execute immediate :stmt;
stmt = 'create table ' + %trim(lib) + '/gn7p (a int not null)';
exec sql prepare p from :stmt;
exec sql execute p;
say('PREPARED ' + %char(sqlcode) + ' ' + sqlstate);
stmt = 'drop table ' + %trim(lib) + '/gn7i';
exec sql execute immediate :stmt;
stmt = 'create table ' + %trim(lib) + '/gn7i (a int not null)';
exec sql execute immediate :stmt;
say('IMMEDIATE ' + %char(sqlcode) + ' ' + sqlstate);
stmt = 'drop table ' + %trim(lib) + '/gn7p';
exec sql execute immediate :stmt;
stmt = 'drop table ' + %trim(lib) + '/gn7i';
exec sql execute immediate :stmt;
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

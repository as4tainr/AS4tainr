**FREE
// CREATE OR REPLACE TABLE, CREATE TABLE AS (a query) WITH DATA and CREATE
// TABLE LIKE, in a library with no journal QSQJRN (the program's
// parameter), by EXECUTE IMMEDIATE: SQLCODE and SQLSTATE of each.
// Captured on PUB400 (tools/golden/sql-create-table-journal.txt n7r_run).
ctl-opt dftactgrp(*no);
dcl-pi *n;
  lib char(10);
end-pi;
dcl-s stmt varchar(200);
dcl-s l varchar(10);
exec sql set option commit = *none;
l = %trim(lib);
stmt = 'drop table ' + l + '/gn7a';
exec sql execute immediate :stmt;
stmt = 'drop table ' + l + '/gn7l';
exec sql execute immediate :stmt;
stmt = 'create or replace table ' + l + '/gn7r (a int not null)';
exec sql execute immediate :stmt;
say('REPLACE ' + %char(sqlcode) + ' ' + sqlstate);
stmt = 'create table ' + l + '/gn7a as (select a from ' + l + '/gn7r) with data';
exec sql execute immediate :stmt;
say('AS ' + %char(sqlcode) + ' ' + sqlstate);
stmt = 'create table ' + l + '/gn7l like ' + l + '/gn7r';
exec sql execute immediate :stmt;
say('LIKE ' + %char(sqlcode) + ' ' + sqlstate);
stmt = 'drop table ' + l + '/gn7a';
exec sql execute immediate :stmt;
stmt = 'drop table ' + l + '/gn7l';
exec sql execute immediate :stmt;
stmt = 'drop table ' + l + '/gn7r';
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

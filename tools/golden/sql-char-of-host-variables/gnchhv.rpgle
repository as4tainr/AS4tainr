**FREE
// CHAR of RPG host variables of each numeric type (int 5, 10, 20,
// packed 7,0 and 7,2, zoned 5,1): the result between brackets and
// its LENGTH; then a division of an int(10) and of a packed(7,0) host
// variable by 2, and CHAR of the packed one's division.
// Captured on PUB400 (tools/golden/sql-char-of-host-variables.txt nhx_run).
ctl-opt dftactgrp(*no);
dcl-s h5 int(5) inz(-21);
dcl-s h10 int(10) inz(-21);
dcl-s h20 int(20) inz(-21);
dcl-s p70 packed(7:0) inz(21);
dcl-s p72 packed(7:2) inz(-2.5);
dcl-s z51 zoned(5:1) inz(3.5);
dcl-s t varchar(60);
dcl-s n int(10);
dcl-s r packed(31:10);
exec sql set option commit = *none;
exec sql values ('[' concat char(:h5) concat ']', length(char(:h5))) into :t, :n;
say('I5 ' + %char(sqlcode) + ' ' + t + ' ' + %char(n));
exec sql values ('[' concat char(:h10) concat ']', length(char(:h10))) into :t, :n;
say('I10 ' + %char(sqlcode) + ' ' + t + ' ' + %char(n));
exec sql values ('[' concat char(:h20) concat ']', length(char(:h20))) into :t, :n;
say('I20 ' + %char(sqlcode) + ' ' + t + ' ' + %char(n));
exec sql values ('[' concat char(:p70) concat ']', length(char(:p70))) into :t, :n;
say('P70 ' + %char(sqlcode) + ' ' + t + ' ' + %char(n));
exec sql values ('[' concat char(:p72) concat ']', length(char(:p72))) into :t, :n;
say('P72 ' + %char(sqlcode) + ' ' + t + ' ' + %char(n));
exec sql values ('[' concat char(:z51) concat ']', length(char(:z51))) into :t, :n;
say('Z51 ' + %char(sqlcode) + ' ' + t + ' ' + %char(n));
exec sql values :h10 / 2 into :r;
say('DIVI ' + %char(sqlcode) + ' ' + %char(r));
exec sql values :p70 / 2 into :r;
say('DIVP ' + %char(sqlcode) + ' ' + %char(r));
exec sql values '[' concat char(:p70 / 2) concat ']' into :t;
say('CDIV ' + %char(sqlcode) + ' ' + t);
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

**FREE
// VARCHAR(5) columns assigned longer values (blanks past the length, other
// characters past it), and string functions and comparisons on a VARCHAR
// value with trailing blanks ('AB  ').
ctl-opt dftactgrp(*no);
dcl-s n1 int(10);
dcl-s n2 int(10);
dcl-s n3 int(10);
dcl-s n4 int(10);
dcl-s n5 int(10);
dcl-s n6 int(10);
dcl-s c10 char(10) inz('AB');
dcl-s v10 varchar(10) inz('ABCDE   ');
dcl-s hv2 varchar(10) inz('AB  ');
dcl-s t1 varchar(60);
dcl-s t2 varchar(60);
dcl-s t3 varchar(60);
exec sql set option commit = *none;
exec sql drop table qtemp/gnvs;
exec sql create table qtemp/gnvs (k int, v varchar(5));
exec sql insert into qtemp/gnvs values (1, :c10);
say('INSC10 ' + %char(sqlcode));
exec sql insert into qtemp/gnvs values (2, :v10);
say('INSV10 ' + %char(sqlcode));
exec sql insert into qtemp/gnvs values (3, 'ABCDEFG');
say('INSLONG ' + %char(sqlcode));
exec sql insert into qtemp/gnvs values (4, 'AB' concat '        ');
say('INSCAT ' + %char(sqlcode));
exec sql update qtemp/gnvs set v = :c10 where k = 2;
say('UPDC10 ' + %char(sqlcode));
exec sql select
  (select length(v) from qtemp/gnvs where k = 1),
  (select length(v) from qtemp/gnvs where k = 2),
  (select count(*) from qtemp/gnvs where k = 3),
  (select length(v) from qtemp/gnvs where k = 4)
  into :n1, :n2, :n3, :n4 from sysibm.sysdummy1;
say('LENS ' + %char(sqlcode) + ' ' + %char(n1) + ' ' + %char(n2) + ' '
    + %char(n3) + ' ' + %char(n4));
exec sql drop table qtemp/gnvf;
exec sql create table qtemp/gnvf (v varchar(10), c char(5));
exec sql insert into qtemp/gnvf values ('AB  ', 'AB');
exec sql select locate(' ', v), length(replace(v, 'A', 'X')), hex(v),
  length(substr(v, 2)), length(upper(v)), hex(right(v, 2))
  into :n1, :n2, :t1, :n3, :n4, :t2 from qtemp/gnvf;
say('FN1 ' + %char(sqlcode) + ' ' + %char(n1) + ' ' + %char(n2) + ' '
    + t1 + ' ' + %char(n3) + ' ' + %char(n4) + ' ' + t2);
exec sql select length(strip(v)), length(translate(v)), length(char(v)),
  length(varchar(c)), length(coalesce(v, 'x')), locate_in_string(v, ' ', -1)
  into :n1, :n2, :n3, :n4, :n5, :n6 from qtemp/gnvf;
say('FN2 ' + %char(sqlcode) + ' ' + %char(n1) + ' ' + %char(n2) + ' '
    + %char(n3) + ' ' + %char(n4) + ' ' + %char(n5) + ' ' + %char(n6));
exec sql select
  (select count(*) from qtemp/gnvf where substr(v, 1, 3) = 'AB'),
  (select count(*) from qtemp/gnvf where v concat 'x' = 'AB  x'),
  (select count(*) from qtemp/gnvf where rtrim(v) = 'AB '),
  (select count(*) from qtemp/gnvf where :hv2 = c),
  (select count(*) from qtemp/gnvf where v = :hv2),
  (select count(*) from qtemp/gnvf where upper(v) = 'AB')
  into :n1, :n2, :n3, :n4, :n5, :n6 from sysibm.sysdummy1;
say('CMP ' + %char(sqlcode) + ' ' + %char(n1) + ' ' + %char(n2) + ' '
    + %char(n3) + ' ' + %char(n4) + ' ' + %char(n5) + ' ' + %char(n6));
exec sql select '[' concat substr(v, 1, 3) concat ']',
  '[' concat replace(v, 'B', 'b') concat ']',
  '[' concat coalesce(v, 'x') concat ']'
  into :t1, :t2, :t3 from qtemp/gnvf;
say('TXT ' + %char(sqlcode) + ' ' + t1 + ' ' + t2 + ' ' + t3);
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

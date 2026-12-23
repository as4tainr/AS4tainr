**FREE
// VARCHAR values with trailing blanks and CHAR values put in VARCHAR:
// comparisons, DISTINCT, GROUP BY, UNION, IN, LIKE with a CHAR host
// variable, a CHAR host variable and a CHAR column stored in a VARCHAR
// column, INSERT from a SELECT, CONCAT and CAST lengths, CASE mixing
// CHAR and VARCHAR.
ctl-opt dftactgrp(*no);
dcl-s n1 int(10);
dcl-s n2 int(10);
dcl-s n3 int(10);
dcl-s n4 int(10);
dcl-s n5 int(10);
dcl-s n6 int(10);
dcl-s hc char(5) inz('AB');
dcl-s hp char(5) inz('AB%');
dcl-s hv varchar(5) inz('AB%');
dcl-s t1 varchar(40);
dcl-s t2 varchar(40);
dcl-s t3 varchar(40);
exec sql set option commit = *none;
exec sql drop table qtemp/gnvt;
exec sql create table qtemp/gnvt (k int, v varchar(10), c char(5),
  w varchar(10), x varchar(10));
exec sql insert into qtemp/gnvt values (1, 'AB  ', 'AB', null, 'AB'),
  (2, 'AB', 'AB', null, 'AB ');
say('INS ' + %char(sqlcode));
exec sql select
  (select count(*) from qtemp/gnvt where v = 'AB'),
  (select count(*) from qtemp/gnvt where v = x),
  (select count(*) from qtemp/gnvt where v = c),
  (select count(*) from qtemp/gnvt where v = :hc),
  (select count(*) from qtemp/gnvt where v in ('AB', 'CD')),
  (select count(*) from qtemp/gnvt where v > 'AB')
  into :n1, :n2, :n3, :n4, :n5, :n6 from sysibm.sysdummy1;
say('EQ ' + %char(sqlcode) + ' ' + %char(n1) + ' ' + %char(n2) + ' '
    + %char(n3) + ' ' + %char(n4) + ' ' + %char(n5) + ' ' + %char(n6));
exec sql select
  (select count(distinct v) from qtemp/gnvt),
  (select count(*) from (select v from qtemp/gnvt group by v) g),
  (select count(*) from (select v from qtemp/gnvt union select x
     from qtemp/gnvt) u),
  (select length(max(v)) from qtemp/gnvt),
  (select length(min(v)) from qtemp/gnvt)
  into :n1, :n2, :n3, :n4, :n5 from sysibm.sysdummy1;
say('GRP ' + %char(sqlcode) + ' ' + %char(n1) + ' ' + %char(n2) + ' '
    + %char(n3) + ' ' + %char(n4) + ' ' + %char(n5));
exec sql select
  (select count(*) from qtemp/gnvt where v like :hp),
  (select count(*) from qtemp/gnvt where v like :hv),
  (select count(*) from qtemp/gnvt where c like :hp),
  (select count(*) from qtemp/gnvt where c like 'AB%')
  into :n1, :n2, :n3, :n4 from sysibm.sysdummy1;
say('LIKE ' + %char(sqlcode) + ' ' + %char(n1) + ' ' + %char(n2) + ' '
    + %char(n3) + ' ' + %char(n4));
exec sql update qtemp/gnvt set w = :hc where k = 1;
exec sql update qtemp/gnvt set w = c where k = 2;
exec sql insert into qtemp/gnvt (k, w) select 3, c from qtemp/gnvt
  where k = 1;
exec sql select
  (select length(w) from qtemp/gnvt where k = 1),
  (select length(w) from qtemp/gnvt where k = 2),
  (select length(w) from qtemp/gnvt where k = 3),
  (select '[' concat w concat ']' from qtemp/gnvt where k = 1)
  into :n1, :n2, :n3, :t1 from sysibm.sysdummy1;
say('STORE ' + %char(sqlcode) + ' ' + %char(n1) + ' ' + %char(n2) + ' '
    + %char(n3) + ' ' + t1);
exec sql select length(c concat c), length(c concat 'x'),
  length(c concat v), length(v concat c),
  length(cast(c as varchar(10))), '[' concat cast(c as varchar(10)) concat ']'
  into :n1, :n2, :n3, :n4, :n5, :t1 from qtemp/gnvt where k = 1;
say('CAT ' + %char(sqlcode) + ' ' + %char(n1) + ' ' + %char(n2) + ' '
    + %char(n3) + ' ' + %char(n4) + ' ' + %char(n5) + ' ' + t1);
exec sql select
  (select '[' concat case when k = 1 then c else v end concat ']'
     from qtemp/gnvt where k = 1),
  (select '[' concat case when k = 1 then c else v end concat ']'
     from qtemp/gnvt where k = 2),
  (select '[' concat v concat ']' from qtemp/gnvt where k = 1)
  into :t1, :t2, :t3 from sysibm.sysdummy1;
say('CASE ' + %char(sqlcode) + ' ' + t1 + ' ' + t2 + ' ' + t3);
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

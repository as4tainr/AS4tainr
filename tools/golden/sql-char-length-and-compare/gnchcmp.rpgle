**FREE
// CHAR of INTEGER, SMALLINT, BIGINT, DECIMAL and NUMERIC columns:
// compared with a constant, a CHAR and a VARCHAR column; LENGTH of each
// and of the CHAR and VARCHAR columns; stored in a VARCHAR column; in
// RTRIM, CASE, COALESCE and UNION; fetched into a VARCHAR host variable.
// Captured on PUB400 (tools/golden/sql-char-length-and-compare.txt ncl_run).
ctl-opt dftactgrp(*no);
dcl-s n1 int(10);
dcl-s n2 int(10);
dcl-s n3 int(10);
dcl-s n4 int(10);
dcl-s n5 int(10);
dcl-s n6 int(10);
dcl-s n7 int(10);
dcl-s t1 varchar(40);
dcl-s t2 varchar(40);
dcl-s t3 varchar(40);
dcl-s vc varchar(20);
dcl-s line varchar(200);
exec sql set option commit = *none;
exec sql drop table qtemp/gnct;
exec sql create table qtemp/gnct (id int, si smallint, bi bigint, c char(10),
  v varchar(10), w varchar(20), d decimal(7, 2), p numeric(5, 0));
exec sql insert into qtemp/gnct values (7, -21, 123, '7', '7  ', null, -2.5, 21);
say('INS ' + %char(sqlcode));
exec sql select
  (select count(*) from qtemp/gnct where char(id) = '7'),
  (select count(*) from qtemp/gnct where '7' = char(id)),
  (select count(*) from qtemp/gnct where char(id) = c),
  (select count(*) from qtemp/gnct where char(id) = v),
  (select count(*) from qtemp/gnct where c = char(id)),
  (select count(*) from qtemp/gnct where char(id) = '7    '),
  (select count(*) from qtemp/gnct where char(id) > '7')
  into :n1, :n2, :n3, :n4, :n5, :n6, :n7 from sysibm.sysdummy1;
say('EQ ' + %char(sqlcode) + ' ' + %char(n1) + ' ' + %char(n2) + ' '
    + %char(n3) + ' ' + %char(n4) + ' ' + %char(n5) + ' ' + %char(n6)
    + ' ' + %char(n7));
exec sql select length(c), length(v), length(char(id)), length(char(si)),
  length(char(bi)), length(char(d)), length(char(p))
  into :n1, :n2, :n3, :n4, :n5, :n6, :n7 from qtemp/gnct;
say('LEN ' + %char(sqlcode) + ' ' + %char(n1) + ' ' + %char(n2) + ' '
    + %char(n3) + ' ' + %char(n4) + ' ' + %char(n5) + ' ' + %char(n6)
    + ' ' + %char(n7));
exec sql select '[' concat char(d) concat ']', '[' concat char(p) concat ']',
  '[' concat char(si) concat ']' into :t1, :t2, :t3 from qtemp/gnct;
say('COL ' + %char(sqlcode) + ' ' + t1 + ' ' + t2 + ' ' + t3);
exec sql update qtemp/gnct set w = char(id);
exec sql select '[' concat w concat ']', length(w) into :t1, :n1 from qtemp/gnct;
say('W ' + %char(sqlcode) + ' ' + t1 + ' ' + %char(n1));
exec sql select '[' concat rtrim(char(id)) concat ']',
  '[' concat case when id > 0 then char(id) else v end concat ']',
  '[' concat coalesce(char(id), 'x') concat ']'
  into :t1, :t2, :t3 from qtemp/gnct;
say('R ' + %char(sqlcode) + ' ' + t1 + ' ' + t2 + ' ' + t3);
exec sql select count(*) into :n1 from
  (select char(id) as k from qtemp/gnct union select v from qtemp/gnct) x;
say('U ' + %char(sqlcode) + ' ' + %char(n1));
exec sql select char(id) into :vc from qtemp/gnct;
say('VC ' + %char(sqlcode) + ' [' + vc + '] ' + %char(%len(vc)));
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

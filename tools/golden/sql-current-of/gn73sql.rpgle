**FREE
// UPDATE and DELETE WHERE CURRENT OF. A cursor FOR UPDATE:
// an UPDATE before the first FETCH (-508), an UPDATE of the second row
// with a host variable, a DELETE of the third, an UPDATE after the last
// row (-508), and a DELETE after CLOSE; then the rows left. Captured
// on PUB400 (tools/golden/sql-current-of.txt n73_sql).
ctl-opt dftactgrp(*no);
dcl-s id int(10);
dcl-s nm char(10);
dcl-s line varchar(52);
exec sql set option commit = *none;
exec sql drop table MYLIB/GN73T;
exec sql create table MYLIB/GN73T (id int not null, name char(10));
exec sql insert into MYLIB/GN73T values (1, 'one'), (2, 'two'),
  (3, 'three'), (4, 'four');
exec sql declare c cursor for select id, name from MYLIB/GN73T
  for update of name;
exec sql open c;
nm = 'NEW';
exec sql update MYLIB/GN73T set name = :nm where current of c;
line = 'BEFORE ' + %char(sqlcode);
exec sql fetch c into :id, :nm;
exec sql fetch c into :id, :nm;
nm = 'TWO!';
exec sql update MYLIB/GN73T set name = :nm where current of c;
line += ' UPD ' + %char(sqlcode) + ' ' + %char(sqlerrd(3));
exec sql fetch c into :id, :nm;
exec sql delete from MYLIB/GN73T where current of c;
line += ' DEL ' + %char(sqlcode) + ' ' + %char(sqlerrd(3));
say(line);
exec sql fetch c into :id, :nm;
exec sql fetch c into :id, :nm;
line = 'PAST ' + %char(sqlcode);
exec sql update MYLIB/GN73T set name = :nm where current of c;
line += ' ' + %char(sqlcode);
exec sql close c;
exec sql delete from MYLIB/GN73T where current of c;
say(line + ' CLOSED ' + %char(sqlcode));
exec sql declare l cursor for select id, name from MYLIB/GN73T
  order by id;
exec sql open l;
line = 'LEFT';
dow 1 = 1;
  exec sql fetch l into :id, :nm;
  if sqlcode <> 0;
    leave;
  endif;
  line += ' ' + %char(id) + %trim(nm);
enddo;
exec sql close l;
say(line);
exec sql drop table MYLIB/GN73T;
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

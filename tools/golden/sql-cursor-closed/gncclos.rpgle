**FREE
// UPDATE and DELETE WHERE CURRENT OF a cursor after its CLOSE: SQLCODE
// and SQLSTATE of each. GNCCT holds the rows 1 'one' and 2 'two'.
// Captured on PUB400 (tools/golden/sql-cursor-closed.txt ncc_run).
ctl-opt dftactgrp(*no);
dcl-s id int(10);
dcl-s line varchar(80);
exec sql set option commit = *none;
exec sql declare c cursor for select id from GNCCT for update of name;
exec sql open c;
exec sql fetch c into :id;
line = 'FETCH ' + %char(sqlcode) + ' ' + %char(id);
exec sql close c;
exec sql update GNCCT set name = 'x' where current of c;
line += ' UPD ' + %char(sqlcode) + ' ' + sqlstate;
exec sql delete from GNCCT where current of c;
line += ' DEL ' + %char(sqlcode) + ' ' + sqlstate;
say(line);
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

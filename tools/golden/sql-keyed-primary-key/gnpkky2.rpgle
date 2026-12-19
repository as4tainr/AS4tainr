**FREE
// A table made by SQL with a PRIMARY KEY, declared keyed, the key
// variable defined like the key column: CHAIN 1 (a row) and 2 (none),
// then SETLL *LOVAL and READ twice (the rows were inserted 3 first, then
// 1), with %ERROR, %FOUND, %EOF and the fields. Captured on PUB400
// (tools/golden/sql-keyed-primary-key.txt npk2_run).
ctl-opt dftactgrp(*no);
dcl-f gnpkt keyed rename(gnpkt : gnpktr);
dcl-s key like(k);

key = 1;
chain(e) key gnpkt;
say('C1 ' + %char(%error) + ' ' + %char(%found(gnpkt)) + ' ' + s);
key = 2;
chain(e) key gnpkt;
say('C2 ' + %char(%error) + ' ' + %char(%found(gnpkt)));
setll *loval gnpkt;
read gnpkt;
say('R1 ' + %char(%eof(gnpkt)) + ' ' + %char(k) + ' ' + s);
read gnpkt;
say('R2 ' + %char(%eof(gnpkt)) + ' ' + %char(k) + ' ' + s);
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

**FREE
// A table made by SQL whose PRIMARY KEY column has a long SQL name,
// declared keyed and opened by EXTFILE (the library is the program's
// parameter): CHAIN 1 (a row) and 2 (none), then SETLL *LOVAL and READ
// twice (the rows were inserted 3 first, then 1).
// Captured on PUB400 (tools/golden/sql-keyed-primary-key.txt npk3_run).
ctl-opt dftactgrp(*no);
dcl-pi *n;
  lib char(10);
end-pi;
dcl-f gnpkl keyed rename(gnpkl : gnpklr) extfile(fname) usropn;
dcl-s fname char(21);
dcl-s key packed(9 : 0);

fname = %trim(lib) + '/GNPKL';
open gnpkl;
key = 1;
chain(e) key gnpkl;
say('C1 ' + %char(%error) + ' ' + %char(%found(gnpkl)) + ' ' + s);
key = 2;
chain(e) key gnpkl;
say('C2 ' + %char(%error) + ' ' + %char(%found(gnpkl)));
setll *loval gnpkl;
read gnpkl;
say('R1 ' + %char(%eof(gnpkl)) + ' ' + s);
read gnpkl;
say('R2 ' + %char(%eof(gnpkl)) + ' ' + s);
close gnpkl;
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

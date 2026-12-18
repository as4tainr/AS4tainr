**FREE
// COMMIT and ROLLBACK, the program's first SQL statements, in a program
// made with COMMIT(*NONE): SQLCODE, SQLSTATE and SQLERRD(3) of each.
// Captured on PUB400 (tools/golden/sql-commit-none.txt ncm_run).
ctl-opt dftactgrp(*no);
dcl-s line varchar(80);
exec sql commit;
line = 'COMMIT ' + %char(sqlcode) + ' ' + sqlstate + ' ' + %char(sqlerrd(3));
exec sql rollback;
line += ' ROLLBACK ' + %char(sqlcode) + ' ' + sqlstate + ' ' + %char(sqlerrd(3));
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

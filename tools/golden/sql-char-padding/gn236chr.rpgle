**FREE
// docs/fidelity-gaps.md ("Embedded SQL character host variables",
// "SUBSTR and string comparisons"): a CHAR(10) host variable stored in a VARCHAR column, put in a
// concatenation and used as a LIKE pattern; SUBSTR of a VARCHAR compared
// with a shorter constant.
ctl-opt dftactgrp(*no);
dcl-s c char(10) inz('ab');
dcl-s pat char(5) inz('ab%');
dcl-s n int(10);
dcl-s t varchar(40);
dcl-s line varchar(200);
exec sql set option commit = *none;
exec sql drop table qtemp/gn236t;
exec sql create table qtemp/gn236t (v varchar(20), w varchar(20));
exec sql insert into qtemp/gn236t values(:c, 'ABC       ');
exec sql select length(v), '[' concat v concat ']' into :n, :t from qtemp/gn236t;
line = 'V ' + %char(sqlcode) + ' ' + %char(n) + ' ' + t;
exec sql values '[' concat :c concat ']' into :t;
line += ' | C ' + %char(sqlcode) + ' ' + t;
exec sql select count(*) into :n from qtemp/gn236t where v like :pat;
line += ' | L ' + %char(sqlcode) + ' ' + %char(n);
exec sql select count(*) into :n from qtemp/gn236t where substr(w, 1, 10) = 'ABC';
line += ' | S ' + %char(sqlcode) + ' ' + %char(n);
exec sql select count(*) into :n from qtemp/gn236t where w = 'ABC';
line += ' | W ' + %char(sqlcode) + ' ' + %char(n);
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

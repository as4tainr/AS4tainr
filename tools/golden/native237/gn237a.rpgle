**FREE
// Roadmap item 2: a database file's authority while a job has it open.
// The program opens FNAME, writes a record, waits DLY seconds (another job
// changes the file's authority meanwhile), writes a second record, and
// notes each step's outcome in the data area DANAME (an error as its file
// status). Captured on PUB400 (tools/golden/native237.txt).
ctl-opt dftactgrp(*no) actgrp(*new);
dcl-pi *n;
  fname char(21);
  dly char(3);
  daname char(21);
end-pi;
dcl-f gn237f usage(*input:*output) extfile(fname) usropn;
dcl-s res char(60) dtaara(daname);
dcl-pr qcmdexc extpgm('QCMDEXC');
  cmd char(100) const;
  len packed(15:5) const;
end-pr;
dcl-s c varchar(100);

note('start');
monitor;
  open gn237f;
on-error;
  note('open ' + %char(%status(gn237f)));
  *inlr = *on;
  return;
endmon;
note('open ok');
k = 1;
t = 'before';
monitor;
  write gn237r;
  note('w1 ok');
on-error;
  note('w1 ' + %char(%status(gn237f)));
endmon;
c = 'DLYJOB DLY(' + dly + ')';
qcmdexc(c : %len(c));
k = 2;
t = 'after';
monitor;
  write gn237r;
  note('w2 ok');
on-error;
  note('w2 ' + %char(%status(gn237f)));
endmon;
close gn237f;
*inlr = *on;

dcl-proc note;
  dcl-pi *n;
    s varchar(30) const;
  end-pi;
  in *lock res;
  res = %trim(res) + ' ' + s;
  out res;
end-proc;

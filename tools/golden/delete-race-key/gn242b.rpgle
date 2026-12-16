**FREE
// The job that reads by key while the other job (GN242A) holds a record
// and then deletes it. File rows (group line): 1 1, 1 2, 1 3, 2 1.
// MODE E: SETLL 1, READE 1 reads 1 1, then READE 1 meets 1 2, held.
// MODE Q: SETGT 1, READPE 1 meets 1 3, held.
// MODE X: SETLL 1, READE 1 meets 1 1, held, the last record of group 1.
// Each read is noted in the data area DANAME with what it found (group
// and line, end of file or file status) and the seconds it took.
// Captured on PUB400 (tools/golden/delete-race-key.txt).
ctl-opt dftactgrp(*no) actgrp(*new);
dcl-pi *n;
  fname char(21);
  mode char(1);
  daname char(21);
end-pi;
dcl-f gn242p usage(*update) keyed extfile(fname) usropn;
dcl-s res char(200) dtaara(daname);
dcl-s kg zoned(3 : 0);
dcl-s t1 timestamp;

open gn242p;
kg = 1;
select;
when mode = 'E';
  setll kg gn242p;
  reade(e) kg gn242p;
  show('E1' : 0);
  t1 = %timestamp();
  reade(e) kg gn242p;
  show('E2' : %diff(%timestamp() : t1 : *seconds));
when mode = 'Q';
  setgt kg gn242p;
  t1 = %timestamp();
  readpe(e) kg gn242p;
  show('Q1' : %diff(%timestamp() : t1 : *seconds));
when mode = 'X';
  setll kg gn242p;
  t1 = %timestamp();
  reade(e) kg gn242p;
  show('X1' : %diff(%timestamp() : t1 : *seconds));
endsl;
close gn242p;
*inlr = *on;

dcl-proc show;
  dcl-pi *n;
    lbl char(2) const;
    secs int(10) const;
  end-pi;
  dcl-s s varchar(40);
  if %error;
    s = 'status ' + %char(%status(gn242p));
  elseif %eof(gn242p);
    s = 'eof';
  else;
    s = %char(g) + '-' + %char(l);
  endif;
  in *lock res;
  res = %trim(res) + ' ' + lbl + ':' + s + ' ' + %char(secs) + 's;';
  out res;
end-proc;

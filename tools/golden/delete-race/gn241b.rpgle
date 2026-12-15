**FREE
// The job that reads while the other job (GN241A) holds a record and then
// deletes it. MODE R: READ record 1, then READ, which meets record 2 held
// by GN241A; then CHAIN of 2. MODE C: CHAIN of 3, held by GN241A. MODE P:
// SETGT *HIVAL and READP record 6, then READP, which meets record 5 held
// by GN241A. Each read is noted in the data area DANAME with what it
// found (key, end of file or file status) and the seconds it took.
// Captured on PUB400 (tools/golden/delete-race.txt).
ctl-opt dftactgrp(*no) actgrp(*new);
dcl-pi *n;
  fname char(21);
  mode char(1);
  daname char(21);
end-pi;
dcl-f gn241p usage(*update) keyed extfile(fname) usropn;
dcl-s res char(200) dtaara(daname);
dcl-s kv zoned(3 : 0);
dcl-s t1 timestamp;

open gn241p;
select;
when mode = 'R';
  setll *loval gn241p;
  read(e) gn241p;
  show('R1' : 0);
  t1 = %timestamp();
  read(e) gn241p;
  show('R2' : %diff(%timestamp() : t1 : *seconds));
  unlock gn241p;
  kv = 2;
  chain(e) kv gn241p;
  show('C2' : 0);
when mode = 'C';
  kv = 3;
  t1 = %timestamp();
  chain(e) kv gn241p;
  show('C3' : %diff(%timestamp() : t1 : *seconds));
when mode = 'P';
  setgt *hival gn241p;
  readp(e) gn241p;
  show('P1' : 0);
  t1 = %timestamp();
  readp(e) gn241p;
  show('P2' : %diff(%timestamp() : t1 : *seconds));
endsl;
close gn241p;
*inlr = *on;

dcl-proc show;
  dcl-pi *n;
    lbl char(2) const;
    secs int(10) const;
  end-pi;
  dcl-s s varchar(40);
  if %error;
    s = 'status ' + %char(%status(gn241p));
  elseif lbl = 'C2' or lbl = 'C3';
    if %found(gn241p);
      s = 'found ' + %char(k);
    else;
      s = 'notfound';
    endif;
  elseif %eof(gn241p);
    s = 'eof';
  else;
    s = %char(k);
  endif;
  in *lock res;
  res = %trim(res) + ' ' + lbl + ':' + s + ' ' + %char(secs) + 's;';
  out res;
end-proc;

**FREE
// The job that holds a record: it reads record (GRP, LIN) for update (and
// so locks it), notes "locked" in the data area DANAME, waits DLY seconds
// while the other job's read waits for the lock, then deletes the record
// (which releases it) and notes "deleted". Captured on PUB400
// (tools/golden/delete-race-key.txt).
ctl-opt dftactgrp(*no) actgrp(*new);
dcl-pi *n;
  fname char(21);
  grp char(3);
  lin char(3);
  dly char(3);
  daname char(21);
end-pi;
dcl-f gn242p usage(*update : *delete) keyed extfile(fname) usropn;
dcl-s res char(60) dtaara(daname);
dcl-pr qcmdexc extpgm('QCMDEXC');
  cmd char(100) const;
  len packed(15:5) const;
end-pr;
dcl-s c varchar(100);
dcl-s kg zoned(3 : 0);
dcl-s kl zoned(3 : 0);

open gn242p;
kg = %int(grp);
kl = %int(lin);
chain(e) (kg : kl) gn242p;
if %error;
  note('chain ' + %char(%status(gn242p)));
elseif not %found(gn242p);
  note('notfound');
else;
  note('locked');
  c = 'DLYJOB DLY(' + dly + ')';
  qcmdexc(c : %len(c));
  delete(e) gn242r;
  if %error;
    note('delete ' + %char(%status(gn242p)));
  else;
    note('deleted');
  endif;
endif;
close gn242p;
*inlr = *on;

dcl-proc note;
  dcl-pi *n;
    s varchar(30) const;
  end-pi;
  in *lock res;
  res = %trim(res) + ' ' + s;
  out res;
end-proc;

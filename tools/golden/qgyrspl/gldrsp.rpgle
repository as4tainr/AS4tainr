**FREE
// Golden QGY/QGYRSPL for as4tainr (tools/golden/qgyrspl.txt): the call
// IBM i Access Client Solutions makes to show an SCS spooled file as
// text, with the parameters it passed (as4tainr's AS4TAINR_HOSTCMD_TRACE,
// 2026-11-13): receiver (16384), its length, *OPEN, 10 bytes of x'00',
// GUIP0100, the spooled file's name (10) and number (4), the qualified
// job name, '1', two 4-byte binaries (1, 1), a 4-byte binary 0, the job's
// system name, the date (CYYMMDD) and time (HHMMSS) it was created.
// Run for GLDSPL (two pages, printed by GLDSPL) with the two binaries
// (1, 1), (2, 1) and (1, 2); each receiver is written as hexadecimal to
// GLDSPO (ID, VAL: 50 bytes a record), printed with CPYF. Then *OPEN of
// page 1 and *MORE for page 2 as ACS follows it (4 and 5).
ctl-opt dftactgrp(*no) actgrp(*new);

dcl-f GLDSPO usage(*output) block(*no) rename(GLDSPO: OUTR);

dcl-ds psds psds qualified;
  status *status;
  excid char(7) pos(40);
end-ds;

dcl-ds err qualified;
  prov int(10) inz(16);
  avail int(10) inz(0);
  msgid char(7);
  *n char(1);
end-ds;

dcl-pr qgyolspl extpgm('QGYOLSPL');
  rcv char(32767) options(*varsize);
  rcvlen int(10) const;
  info char(80);
  count int(10) const;
  sort char(256) const options(*varsize);
  filter char(256) const options(*varsize);
  job char(26) const;
  fmt char(8) const;
  e likeds(err);
end-pr;
dcl-pr qcmdexc extpgm('QCMDEXC');
  cmd char(200) const;
  len packed(15 : 5) const;
end-pr;
dcl-pr qgygtle extpgm('QGYGTLE');
  rcv char(32767) options(*varsize);
  rcvlen int(10) const;
  handle char(4) const;
  info char(80);
  count int(10) const;
  start int(10) const;
  e likeds(err);
end-pr;
dcl-pr qgyclst extpgm('QGYCLST');
  handle char(4) const;
  e likeds(err);
end-pr;
dcl-pr qgyrspl extpgm('QGY/QGYRSPL');
  rcv char(16384) options(*varsize);
  rcvlen int(10) const;
  action char(10) const;
  p4 char(10) const;
  fmt char(8) const;
  splf char(14) const;
  job char(26) const;
  p8 char(1) const;
  p9 char(8) const;
  p10 char(4) const;
  sys char(8) const;
  date char(7) const;
  time char(6) const;
end-pr;
dcl-ds filter qualified;
  usercount int(10) inz(1);
  user char(10) inz('*CURRENT');
  *n char(2) inz(x'0000');
  outqcount int(10) inz(1);
  outq char(10) inz('*ALL');
  outqlib char(10) inz(*blank);
  formtype char(10) inz('*ALL');
  userdata char(10) inz('*ALL');
  statuscount int(10) inz(1);
  status char(10) inz('*ALL');
  *n char(2) inz(x'0000');
  devcount int(10) inz(1);
  dev char(10) inz('*ALL');
  *n char(2) inz(x'0000');
end-ds;
dcl-ds info len(80) qualified;
  total int(10) pos(1);
  returned int(10) pos(5);
  handle char(4) pos(9);
end-ds;
// OSPL0300: job, user, number, spooled file name and number, date and
// time opened (44, 51), the job's system name (58).
dcl-ds rec len(200) qualified;
  job char(10) pos(1);
  user char(10) pos(11);
  number char(6) pos(21);
  splf char(10) pos(27);
  splfnbr int(10) pos(37);
  date char(7) pos(45);
  time char(6) pos(52);
  sys char(10) pos(59);
end-ds;
dcl-ds one likeds(rec);
dcl-ds splfid len(14) qualified;
  name char(10) pos(1);
  nbr int(10) pos(11);
end-ds;
dcl-ds range len(8) qualified;
  a int(10) pos(1);
  b int(10) pos(5);
end-ds;
dcl-s rcv char(16384);
dcl-s i int(10);
dcl-s k int(10);
dcl-s sort char(256) inz(*allx'00');
dcl-s dummy char(1);
dcl-s zero4 char(4) inz(x'00000000');
dcl-s zero10 char(10) inz(*allx'00');
dcl-s token char(10);

monitor;
  qcmdexc('CALL PGM(AS4TRAINR1/GLDSPL)' : 28);
  qgyolspl(dummy : 0 : info : -1 : sort : filter : ' ' : 'OSPL0300' : err);
  note('1');
  for i = 1 to info.total;
    qgygtle(one : %size(one) : info.handle : info : 1 : i : err);
    if one.splf = 'GLDSPL';
      rec = one;
    endif;
  endfor;
  qgyclst(info.handle : err);
  note('2');
  hexout('R' : %addr(rec) : 68);
  splfid.name = rec.splf;
  splfid.nbr = rec.splfnbr;
  for k = 1 to 3;
    select;
      when k = 1;
        range.a = 1;
        range.b = 1;
      when k = 2;
        range.a = 2;
        range.b = 1;
      other;
        range.a = 1;
        range.b = 2;
    endsl;
    rcv = *allx'00';
    monitor;
      qgyrspl(rcv : %size(rcv) : '*OPEN' : zero10 : 'GUIP0100' : splfid :
              rec.job + rec.user + rec.number : '1' : range : zero4 :
              %subst(rec.sys : 1 : 8) : rec.date : rec.time);
      ID = 'C' + %char(k);
      VAL = 'OK';
      write OUTR;
    on-error;
      ID = 'C' + %char(k);
      VAL = %char(psds.status) + ' ' + psds.excid;
      write OUTR;
    endmon;
    hexout(%char(k) : %addr(rcv) : 3000);
  endfor;
  // *MORE, as ACS calls it after *OPEN (AS4TAINR_HOSTCMD_TRACE
  // 2026-11-13): parameter 4 the 10 bytes at offset 28 of *OPEN's
  // receiver, receiver length 11036, start page 2, one page.
  rcv = *allx'00';
  range.a = 1;
  range.b = 1;
  monitor;
    qgyrspl(rcv : %size(rcv) : '*OPEN' : zero10 : 'GUIP0100' : splfid :
            rec.job + rec.user + rec.number : '1' : range : zero4 :
            %subst(rec.sys : 1 : 8) : rec.date : rec.time);
    ID = 'C4';
    VAL = 'OK';
    write OUTR;
  on-error;
    ID = 'C4';
    VAL = %char(psds.status) + ' ' + psds.excid;
    write OUTR;
  endmon;
  token = %subst(rcv : 29 : 10);
  hexout('4' : %addr(rcv) : 100);
  rcv = *allx'00';
  range.a = 2;
  range.b = 1;
  monitor;
    qgyrspl(rcv : 11036 : '*MORE' : token : 'GUIP0100' : splfid :
            rec.job + rec.user + rec.number : '1' : range : zero4 :
            %subst(rec.sys : 1 : 8) : rec.date : rec.time);
    ID = 'C5';
    VAL = 'OK';
    write OUTR;
  on-error;
    ID = 'C5';
    VAL = %char(psds.status) + ' ' + psds.excid;
    write OUTR;
  endmon;
  hexout('5' : %addr(rcv) : 3000);
  qcmdexc('DLTSPLF FILE(GLDSPL) SPLNBR(*LAST)' : 34);
on-error;
  ID = 'ERR';
  VAL = %char(psds.status) + ' ' + psds.excid;
  write OUTR;
endmon;
*inlr = *on;

// An API's error (its message ID), or OK: record E<step>.
dcl-proc note;
  dcl-pi *n;
    step char(1) const;
  end-pi;
  ID = 'E' + step;
  if err.avail > 0;
    VAL = err.msgid;
  else;
    VAL = 'OK';
  endif;
  write OUTR;
  err.avail = 0;
end-proc;

// Bytes as hexadecimal (a procedure named DUMP would be the DUMP
// operation), 50 bytes a record: ID is the prefix and the
// offset in the piece.
dcl-proc hexout;
  dcl-pi *n;
    prefix char(1) const;
    at pointer const;
    len int(10) const;
  end-pi;
  dcl-s b char(1) based(pb);
  dcl-s pb pointer;
  dcl-s i int(10);
  dcl-s n int(10);
  dcl-s hex char(16) inz('0123456789ABCDEF');
  dcl-ds byte;
    c char(1);
    u uns(3) overlay(c);
  end-ds;
  dcl-s line varchar(100);
  for i = 0 to len - 1;
    if %rem(i : 50) = 0;
      line = '';
    endif;
    pb = at + i;
    c = b;
    n = u;
    line += %subst(hex : %div(n : 16) + 1 : 1) + %subst(hex : %rem(n : 16) + 1 : 1);
    if %rem(i : 50) = 49 or i = len - 1;
      ID = prefix + %editc(%dec(i - %rem(i : 50) : 6 : 0) : 'X');
      VAL = line;
      write OUTR;
    endif;
  endfor;
end-proc;

**FREE
// Record blocking and the INFDS: the relative record number in the file
// feedback (position 397, binary 4) after each of the first three READs
// of a blocked input file, and after a READ of a file with BLOCK(*NO).
ctl-opt dftactgrp(*no);
dcl-f GNBSF infds(fb);
dcl-f GNBSN extfile('GNBSF') extdesc('GNBSF') block(*no) infds(fbn) rename(GNBSR:GNBSRN) prefix(N_);
dcl-ds fb;
  rrn int(10) pos(397);
end-ds;
dcl-ds fbn;
  rrnn int(10) pos(397);
end-ds;
dcl-s line varchar(200);
dcl-s i int(10);
for i = 1 to 3;
  read GNBSF;
  line += %char(K) + ':' + %char(rrn) + ' ';
endfor;
line += '| ';
for i = 1 to 3;
  read GNBSN;
  line += %char(N_K) + ':' + %char(rrnn) + ' ';
endfor;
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

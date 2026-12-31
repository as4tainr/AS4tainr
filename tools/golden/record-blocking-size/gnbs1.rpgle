**FREE
// Record blocking, how far a block reaches: GNBSF has 2000 records of
// about 110 bytes. Record 1 is read, embedded SQL changes records 50,
// 500, 1000 and 1999, then the program reads on to the end and shows
// what it read for those records. A record read with its old value was
// in a block read before the change.
ctl-opt dftactgrp(*no);
dcl-f GNBSF;
dcl-s line varchar(200);
read GNBSF;
exec sql update GNBSF set V = 'NEW' where K in (50, 500, 1000, 1999);
line = '';
dow not %eof(GNBSF);
  if K = 50 or K = 500 or K = 1000 or K = 1999;
    line += %char(K) + '=' + %trim(V) + ' ';
  endif;
  read GNBSF;
enddo;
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

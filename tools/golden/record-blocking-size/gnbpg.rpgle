**FREE
// Record blocking, the size of a block: record 1 of GNBSG is read, embedded
// SQL changes every other record, then the program reads on and shows
// the first record read with the new value and how many came before it
// with the old one: the records the first block held.
ctl-opt dftactgrp(*no);
dcl-f GNBSG;
dcl-s line varchar(200);
dcl-s old int(10);
dcl-s first int(10);
read GNBSG;
exec sql update GNBSG set V = 'NEW' where K > 1;
read GNBSG;
dow not %eof(GNBSG);
  if %trim(V) = 'NEW';
    first = K;
    leave;
  endif;
  old += 1;
  read GNBSG;
enddo;
line = 'GNBSG first new ' + %char(first) + ' old before it ' + %char(old);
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

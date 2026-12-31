**FREE
// Record blocking: a READ after another open data path of the same job
// (embedded SQL) deleted a record. Record 1 is read, SQL deletes record 2,
// then two more READs. Input only, BLOCK(*NO): not blocked.
ctl-opt dftactgrp(*no);
dcl-f GNBLKF block(*no);

dcl-s line varchar(200);
dcl-s i int(10);

read GNBLKF;
line = %char(K) + ' ' + %trim(V);
exec sql delete from GNBLKF where K = 2;
for i = 1 to 2;
  read GNBLKF;
  if %eof(GNBLKF);
    line += '|EOF';
  else;
    line += '|' + %char(K) + ' ' + %trim(V);
  endif;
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

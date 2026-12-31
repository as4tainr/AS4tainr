**FREE
// Record blocking: a READ after another open data path of the same job
// (embedded SQL) changed a record. Record 1 is read, SQL changes record 2,
// then record 2 is read. BLOCK(*NO): not blocked.
ctl-opt dftactgrp(*no);
dcl-f GNBLKF block(*no);

dcl-s line varchar(200);

read GNBLKF;
line = %char(K) + ' ' + %trim(V);
exec sql update GNBLKF set V = 'NEW' where K = 2;
read GNBLKF;
line += '|' + %char(K) + ' ' + %trim(V);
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

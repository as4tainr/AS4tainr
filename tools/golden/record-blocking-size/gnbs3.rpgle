**FREE
// Record blocking under commitment control: GNBSF read with the COMMIT
// keyword (run by GNBSC under STRCMTCTL LCKLVL(*CHG)). Record 1 is read,
// embedded SQL changes record 2, then record 2 is read.
ctl-opt dftactgrp(*no);
dcl-f GNBSF commit;
dcl-s line varchar(200);
read GNBSF;
line = %char(K) + ' ' + %trim(V);
exec sql update GNBSF set V = 'NEW' where K = 2;
read GNBSF;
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

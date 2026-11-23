**FREE
// An OVERLOAD prototype with END-PR on the same line, then the calls
ctl-opt dftactgrp(*no);
dcl-pr fmt varchar(30) overload(fmtNum : fmtChr) end-pr;
dcl-s line varchar(200);
dcl-s c char(5) inz('abc');

line = fmt(12.5) + '|' + fmt(c);
say(line);
*inlr = *on;

dcl-proc fmtNum;
  dcl-pi *n varchar(30);
    n packed(9:2) const;
  end-pi;
  return 'N' + %char(n);
end-proc;

dcl-proc fmtChr;
  dcl-pi *n varchar(30);
    s varchar(20) const;
  end-pi;
  return 'C' + %trim(s);
end-proc;

// Write one line to gn1.out in the job's current directory (DSPLY under
// `system` goes to QSYSOPR, a queue PUB400 users share).
dcl-proc say;
  dcl-pi *n;
    text varchar(200) const;
  end-pi;
  dcl-s wbuf varchar(200);
  wbuf = text;
  exec sql call qsys2.ifs_write_utf8(path_name => 'gn1.out', line => :wbuf,
                                     overwrite => 'APPEND', end_of_line => 'LF');
end-proc;

       // A date plus a duration in years
       ctl-opt dftactgrp(*no);
       dcl-s d1 date inz(d'2026-03-31');
       dcl-s d2 date;
       d2 = d1 + %years(2);
       say(%char(d2));
       *inlr = *on;
       // Write one line to gn1.out in the job's current directory (DSPLY under
       // `system` goes to QSYSOPR, a queue PUB400 users share).
       dcl-proc say;
         dcl-pi *n;
           text varchar(200) const;
         end-pi;
         dcl-s line varchar(200);
         line = text;
         exec sql call qsys2.ifs_write_utf8(
                  path_name => 'gn1.out',
                  line => :line,
                  overwrite => 'APPEND',
                  end_of_line => 'LF');
       end-proc;

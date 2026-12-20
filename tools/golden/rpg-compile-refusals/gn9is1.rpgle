       // A numeric indicator set by an assignment, then tested
       ctl-opt dftactgrp(*no);
       *in60 = *on;
       if *in60;
         say('ON');
       endif;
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

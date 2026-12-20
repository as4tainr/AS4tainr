     H DFTACTGRP(*NO)
      * A numeric indicator set by SETON, then tested (fixed form)
     C                   SETON                                        60
     C                   IF        *IN60
     C                   CALLP     say('ON')
     C                   ENDIF
     C                   SETON                                        LR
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

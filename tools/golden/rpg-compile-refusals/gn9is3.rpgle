     H DFTACTGRP(*NO)
      * A numeric indicator set by MOVE, then tested (fixed form)
     C                   MOVE      *ON           *IN60
     C                   IF        *IN60
     C                   CALLP     say('ON')
     C                   ENDIF
     C                   SETON                                        LR
       // Write one line to gn1.out in the job's current directory.
       dcl-proc say;
         dcl-pi *n;
           text varchar(200) const;
         end-pi;
         dcl-s wbuf varchar(200);
         wbuf = text;
         exec sql call qsys2.ifs_write_utf8(path_name => 'gn1.out',
                  line => :wbuf, overwrite => 'APPEND', end_of_line => 'LF');
       end-proc;

     H DFTACTGRP(*NO)
     D r               s               *
     D c5              s              5    based(r)
     D n               s             10i 0 inz(0)
     C                   ALLOC     5             R
     C                   EVAL      C5 = 'FIXED'
     C                   EVAL      N = 5
     C                   REALLOC   N             R
     C     'FIXED ['     CAT       C5:0          T                20
     C                   CAT       ']':0         T
     C                   CALLP     say(%trimr(T))
     C                   DEALLOC(N)              R
     C                   IF        R = *NULL
     C                   EVAL      T = 'FIXED DEALLOC NULL'
     C                   CALLP     say(%trimr(T))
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

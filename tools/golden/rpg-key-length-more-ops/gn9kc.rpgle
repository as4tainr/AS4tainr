     H DFTACTGRP(*NO)
      * A KLIST whose character field is shorter than the
      * character key field (CODE 5A).
     FGN221PF   IF   E           K DISK
     D C3              S              3A   INZ('ABC')
     C     KEY           KLIST
     C                   KFLD                    C3
     C     KEY           CHAIN     GN221PF
     C                   SETON                                        LR

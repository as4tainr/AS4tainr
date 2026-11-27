     H DFTACTGRP(*NO)
      * RNF7078 through a KLIST whose first field is
      * shorter than the first key field (ORD zoned 3,0).
     FGN58PF    IF   E           K DISK
     D K1              S              1S 0 INZ(1)
     D K2              S              3P 0 INZ(1)
     C     KEY           KLIST
     C                   KFLD                    K1
     C                   KFLD                    K2
     C     KEY           CHAIN     GN58PF
     C                   SETON                                        LR

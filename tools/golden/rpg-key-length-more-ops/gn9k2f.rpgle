     H DFTACTGRP(*NO)
      * One KLIST used with two files: its field fits the
      * first file's key (ORD 3S 0), not the second's (K5 5S 0).
     FGN58PF    IF   E           K DISK
     FGN9K5PF   IF   E           K DISK
     D K3              S              3S 0 INZ(1)
     C     KEY           KLIST
     C                   KFLD                    K3
     C     KEY           CHAIN     GN58PF
     C     KEY           CHAIN     GN9K5PF
     C                   SETON                                        LR

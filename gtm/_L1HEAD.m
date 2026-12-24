%L1HEAD(DUMP) ; RSD HEADER [ 04.03.07 13:22 ] [ 13.07.06 12:30 ] [ 15.02.06 12:42 ]
 I $ZGBLDIR=$G(^UCI("MGC")) Q " VC "
 N %AT S %AT=""
 N GLD S GLD=$$^%L1GLD
 I $L($G(^[GLD]PL("ESEK",1))),$G(^[GLD]PLUK)'["MLY" S %AT=" "_^[GLD]PL("ESEK",1)_" "
 I $G(^[GLD]PLUK)["MLY",$D(^UCI("MLG")),$P'["/dev/vc/2" S %AT=" "_$G(^[^UCI("MLG")]STAT("NAME")) I '$G(^P1PRM("NOMRKZN")) S %AT=%AT_" "_$G(^[^UCI("MLG")]STAT("MLY","EM","MRKZ"))_" "
 Q %AT

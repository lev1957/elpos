%L3RSEL ; [ 10/23/95  8:09 PM ]
 ;K ^UTILITY($J)
 I $E(%RS)="-" G DEL
 S %P=$$%SRCHPAT^%SRCHPAT(%RS)
 S %RN=0,X=FIRST D:FIRST'=""
 .Q:$D(^ (X))=0  Q:X]LAST  X %P S:$T %RN=%RN+1,^UTILITY($J,FIRST)=""
 F  S X=$O(^ (X)) Q:X=""!(X]LAST)  X %P S:$T %RN=%RN+1,^UTILITY($J,X)=""
 U 0 W !!,?10,%RN," ROUTINE SELECTED."
 Q
DEL ;
 S %P=$$%SRCHPAT^%SRCHPAT($E(%RS,2,$L(%RS))),%RN=0
 S %RN=0,X=FIRST D:FIRST'=""
 .Q:$D(^UTILITY($J,X))=0  Q:X]LAST  X %P I $T S %RN=%RN+1 K ^UTILITY($J,X)
 F  S X=$O(^UTILITY($J,X)) Q:X=""!(X]LAST)  X %P I $T S %RN=%RN+1 K ^UTILITY($J,X)
 U 0 W !!,?10,%RN," ROUTINE DE-SELECTED."
 Q

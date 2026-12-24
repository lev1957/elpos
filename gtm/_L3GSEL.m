%L3GSEL ; [ 06/28/94  6:18 PM ]
 K ^UTILITY($J)
 S %P=$$%SRCHPAT^%SRCHPAT(%RS)
 S %RN=0,X=FIRST D:FIRST'=""
 .Q:$D(@("^"_X))=0  Q:X]LAST  X %P S:$T %RN=%RN+1,^UTILITY($J,FIRST)=""
 F  S X=$O(@("^"_X)) Q:X=""!(X]LAST)  X %P S:$T %RN=%RN+1,^UTILITY($J,X)=""

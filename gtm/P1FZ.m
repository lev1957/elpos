P1FZ(P1DZ) ; [ 04.02.01 10:20 AM ] [ 05/23/98  1:24 PM ] [ 05/22/98 11:05 AM ]
 Q $G(^Z)+1
 ;--------------------------------- OLD --------
 N LZ,Z,N S LZ=$G(^Z) I 'LZ Q 1
 I '$D(^Z(P1DZ)) Q LZ+1
 S N="",Z=0 F  S N=$O(^Z(P1DZ,LZ,N)) Q:N=""  I ^(N)["- Z" S Z=1 Q
 I Z Q LZ+1
 Q LZ

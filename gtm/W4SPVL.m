W4SPVL ; [ 01.01.23 10:30 ] [ 09.04.15 19:30 ] [ 09.01.12 19:39 ] 
 Q
GET(SCR,KEY,ID) ; [ 19.06.10 11:03 ] [
 N VL S VL="<NOGET>"
 I $G(SCR)=""!($G(KEY)="")!($G(ID)="") Q VL
 ;
 I $E(SCR,1,7)="W4LEVPR" D  ;------------------------------------------
 .I ID'="KVZ",ID'="SUGMS" S VL=$$GET1^W4LEVPR(KEY,ID)
 .I ID="KVZ" S VL=$P($G(@$$^W4GNAME@(KEY)),"\")
 .I ID="SUGMS" S VL=$P($G(@$$^W4GNAME@(KEY)),"\",2)
 ;
 ;
 I SCR["W3COLOR" S VL=$$^W3COLORG(SCR,KEY,ID)
 ;
 Q VL
 ;
 ;
PUT(SCR,KEY,ID,VL) ;
 N OK S OK=0
 I $G(SCR)=""!($G(KEY)="")!($G(ID)="") Q 0
 ;
 I SCR["W3COLOR" S OK=$$^W3COLORS(SCR,KEY,ID,VL)
 Q OK
 ;
 ;
PUTALL(SCR,KEY) ;
 N OK S OK=0
 I $G(SCR)=""!($G(KEY)="") Q 0
 ;
 I $E(SCR,1,7)="W4LEVPR" D
 .N OVED S OVED=KEY
 .D PUT^W4LEVPR
 .S @$$^W4GNAME@(OVED)=$G(KVZ)_"\"_$G(SUGMS)
 .S OK=1
 ;
 Q OK
 ;
GETGL(GL,KEY,ID) ;
 N VL S VL="<NOGET>"
 I $G(GL)=""!($G(KEY)="")!($G(ID)="") Q VL
 ;
 I GL="W3COLOR" D
 .S VL=$G(@$$^W4GL(GL)@(KEY,ID))
 ;
 Q VL
 ;
 ;
PUTGL(GL,KEY,ID,VL) ;
 N OK S OK=0
 I $G(GL)=""!($G(KEY)="")!($G(ID)="") Q 0
 ;
 I GL="W3COLOR" D
 .S @$$^W4GL(GL)@(KEY,ID)=VL
 .S OK=1
 ;
 Q OK
 ;
PUTGLALL(GL,KEY,VL) ;
 N OK S OK=0
 I $G(GL)=""!($G(KEY)="") Q 0
 ;
 Q OK
 
 

%L1SCRG ;         [ 15.03.19 12:28 ] [ 20.01.07 12:11 ] [ 16.12.03 10:27 ] 
 S %NMOLD=%NM N FILE,SH,SCH,%YYYY,X1,X2,Y1,Y2,%L1SCS,%PROG,%SCRNOLD,%L1SCRG
 S %L1SCS="",%SCRNOLD=$G(%SCRN)
 S STRING=%S,FILE=%MSC("GLOB") S:$E(FILE)'="^" FILE="^"_FILE
 D UCI^%L3MBGS
 I %TO="PGUP" S @%FNAME=$O(@FILE@(STRING),-1) S %TO="" Q
 I %TO="PGDW" S @%FNAME=$O(@FILE@(STRING)) S %TO="" Q
 S FILE(1)=%MSC("D"),FILE(2)=$G(%MSC("NLN"),30),FILE(3)=$G(%MSC("TOPB"),8)
 S RZD=$G(%MSC("RZD"),"*")
 I $G(%TO)="",'$D(%MSC("CH")) S @%FNAME=STRING D VRB G GETV ; END
 ;
 I $G(%TO)="F6"!($G(%TO)="F7")!((%S="*")!(%S="?")&($G(%TO)="")) D SAVE D  D REST G END
 .S:STRING="*"&($G(%TO)="") %TO="F7",%S="" S:STRING="?"&($G(%TO)="") %TO="F6",%S=""
 .D @$S($G(%TO)="F7":"DAFUS^%L3MBGS",1:"POISK^%L3MBGS")
 .I $G(FLAG)'=""!'$D(STRING) S %SC("ST")="" Q
 .S @%FNAME=STRING D VRB
 ;
 I $G(%TO)="F9",$D(%MSC("CREAT")) D TBL,VRB G END
GETV ;
 I @%FNAME="",$G(%MSC("NEW"))="Y",$G(%MSC("FNC"))'[%TO!(%TO="") S %SC("ER")="" G END
 I @%FNAME="",$G(%MSC("VRB"))?1U.E S @%MSC("VRB")="" G END
 I FILE["(" G END ;
 I @%FNAME'="" D  G:$D(%SC) END D VRB G END
 .I '($D(@(FILE_"(STRING)")))#2,$D(%MSC("CH")) D
 ..I '$D(%MSC("CREAT"))  S %SC("ER")="" Q
 ..S %GET="99 - miwdl . miiw `l" D N^%L1GET I %S'=99 D  Q
 ...I $G(%MSC("NEW"))="Y" S %SC("ER")="" Q
 ...S %SC("ST")="" D VRB Q
 ..D TBL
END S %NM=%NMOLD S %TO=""
 Q
 ;
PROGSET ;
 N N S N="" F  S N=$O(%L1SCRG("SET",N)) Q:N=""  S @N=%L1SCRG("SET",N)
 Q
SAVE I %TYPCRT="PC" D GET^%VIDEO("oldg",0,0,80,24,2) Q
 I $E(%TYPCRT,1,3)="VT5" W $C(27,91),";;;;;;;3$v" Q
 Q
REST ;
 X %XCL I %TYPCRT="PC" D PUT^%VIDEO("oldg",0,0,80,24,2) K oldg Q
 I $E(%TYPCRT,1,3)="VT5",%CVET W $C(27,91),";;;;3;;;$v" Q
 S %SCRN=%SCRNOLD D A^%L1SC
 Q
VRB ;
 Q:$G(%MSC("VRB"))'?1U.E
 Q:'$D(STRING)
 I @%FNAME="" S @%MSC("VRB")="" Q
 N %A S %A=$P($G(@(FILE_"(STRING)")),RZD)
 I %MSC("VRB")=%FNAME,%A="" Q
 S @%MSC("VRB")=%A
 Q
TBL ;
 N GLOB,REST S GLOB=$E(FILE,2,20) S %SC("ST")="" S REST=1
 I GLOB["]" S GLOB=$P(GLOB,"]",2,20)
 I GLOB["|" S GLOB=$P(GLOB,"|",2,20)
 I $D(^TABLs(GLOB)) D SAVE D  D:REST REST Q
 .;;I $G(%SCRN)'="",$D(^TABLs(GLOB,"PROG",%SCRN)) S %PROG=^(%SCRN),%L1SCRG("STRING")=STRING N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%PROG) D ^%L1C D PROGSET,@%PROG Q
 .;;I $D(^TABLs(GLOB,"PROG")) S %PROG=^("PROG"),%PROG("STRING")=STRING Q:$D(^TABLs(GLOB,"NOPROG",%SCRN))  N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%PROG) D ^%L1C D PROGSET,@%PROG Q
 .I $G(%SCRN)'="",$D(^TABLs(GLOB,"PROG",%SCRN)) S %PROG=^(%SCRN) D CALL S REST=0 Q
 .I $D(^TABLs(GLOB,"PROG"))#2 S %PROG=^("PROG"),%L1SCRG("STRING")=STRING Q:$D(^TABLs(GLOB,"NOPROG",%SCRN))  D CALL S REST=0 Q
 .D I^%L1TABL
 S NSNAME=$G(%MSC("NS")) D SAVE D ^%L1SCS
 S @%FNAME=STRING D REST
 Q
CALL ;
 N KEY S KEY="STRING"
 I $G(^TABLs(GLOB,"UCI"))?3U S %PROG=%PROG_"["_^("UCI")_"]"
 I $G(^TABLs(GLOB,"KEY"))?."%"1U.E S KEY=^("KEY") N @KEY S @KEY=STRING
 D ^%L1CALL(%PROG,%SCRN,KEY)
 Q
 

%L3MBGS ;                          [ 31.05.06 09:16 ] [ 17.01.06 18:20 ] [ 12.09.05 18:50 ]
DAFUS ;
 K STRING N %L1,INDEX,MAC,KOD,%FIRST,%I
 N I,INDEX,SH,SCH,%ECHO,SHEM1,SHEM2
 N I,J,N,N1,IN,IN1
 S:$G(FILE(1))="" FILE(1)=8 S:$G(FILE(2))="" FILE(2)=30 S:$G(FILE(3))="" FILE(3)=8
 D UCI
 S MAC=FILE S %HBRY="" K %L1
 I $D(FILE("RB")) S %L1("RB")=""
 S N="" F I=1:1 S N=$O(@FILE@(N)) Q:N=""  Q:I>36
 ;;I $G(%S)'="",%S'?."0",$G(%MSC("FNC"))["FF"!($G(%MBG("FNC"))["FF") D  Q:$G(%TO)="END"
 I $G(%S)'="",%S'?."0",I>36 D  Q:$G(%TO)="END"
 .N %SO S %SO=%S I %S?1N.N S %S=+%S
 .S %FL="" S %GET=": F7 - mlek, F8 - cew llek ,<ENTER> - cewn yetig#13" S %GETIN=%S
 .I %ENGLISH S %GET="SEARCH :(F7 - ALL, F8 - INCUDING CODE ,<ENTER> - FROM CODE#13" S %GETIN=%S
 .D N^%L1GET K %GETIN Q:$G(%TO)="END"  I $G(%TO)="F7" S %S=""
 .I $$HZGTOUCH^%L2MOUSE S %S=%SO
 .I $G(%TO)="",%S'="" D  S MAC="^L3MBGS($J)" Q
 ..K ^L3MBGS($J) N N,I,SS,J1
 ..S N="" F  S N=$O(@FILE@(N)) Q:N=""  I N'<%S S ^L3MBGS($J,N)=""
 .I $G(%TO)="F8",%S'="" D  Q
 ..S J1=0 F I=$L(%S):1:FILE(1) S SS=%S_$TR($J("",I-$L(%S))," ",0) S:$D(@FILE@(SS)) ^L3MBGS($J,SS)="" S N=SS D
 ...F  S N=$O(@FILE@(N)) Q:N=""  Q:$E(N,1,$L(%S))'=%S  S ^L3MBGS($J,N)=""
 ..S J1=0 F I=$L(%S):1:FILE(1) S SS=$TR($J("",FILE(1)-I)," ",0)_%S_$TR($J("",J1)," ",0) S:$D(@FILE@(SS)) ^L3MBGS($J,SS)="" S N=SS D  S J1=J1+1
 ...F  S N=$O(@FILE@(N)) Q:N=""  Q:$E($$NULL^%L1FRM(N),1,$L(%S))'=%S  S ^L3MBGS($J,N)=""
 ..S MAC="^L3MBGS($J)"
 .;;I $G(%TO)="F8" S %L1("US")="$E(+%NXN_$P(%NXN,+%NXN,2,20),1,$L(%S))=%S"
 .I %S'="" U $P S %SAY="   ...oznd `p .dligza "_%S_" mr micew yetig  " X %XMSGV ;(1)
 I %S="" K %L1("US")
 S %L1("EU")=1,%L1("BE")=$G(FILE(3),6) ;;,%L1("NGR")=22
 D HZG
 D ^%L1NU K ^L3MBGS($J) S %TO=""
 Q:FLAG'=""  S STRING=INDEX Q
 Q
POISK ;
 Q:FILE["("
 N FL0 S FL0=$P($E(FILE,2,100),"(")
 I FL0["]" S FL0=$P(FL0,"]",2)
 I FL0["|" S FL0=$P(FL0,"|",2)
 Q:FL0=""  N %ZMSF S %ZMSF="",FLAG=""
 S %GET=$S($D(^TABLs(FL0,"FIND")):"( F6 - illk yetig )",1:"")_" my zlgzd ++24,60,HH,,,C#++15,H,I" ;;++++ agx yetig - my? "
 I %ENGLISH S %GET="BEGINNING OF NAME "_$S($D(^TABLs(FL0,"FIND")):"(ADVANCED SEARCH - F6 )",1:"")_"++24,20,EE,,,C#++15,E,I"
 D ^%L1GET I %S=""&(%TO'="F6")!($G(%TO)="END") S FLAG="AB" G EP
 I %TO'="F6" G PSK1
 N SHEM S SHEM=%S K STRING
 I $L($G(%SCRN)),$D(^TABLs(FL0,"FIND",%SCRN)) D  G:$D(STRING(1)) EP G PSKNU
 .D @(^(%SCRN))
 I $D(^TABLs(FL0,"FIND")) D  G:$D(STRING(1)) EP G PSKNU
 .D @^("FIND")
 G PSK1
PSK(%S) ; -- +FILE
PSK1 K STRING N %L1,INDEX,MAC,KOD,%FIRST,%I
 N I,INDEX,SH,SCH,%ECHO,SHEM1,SHEM2
 N I,J,N,N1,IN,IN1,%GET
 I '$D(%L3MBGSI) S %L3MBGSI="i"
 S:$G(FILE(1))="" FILE(1)=8 S:$G(FILE(2))="" FILE(2)=30 S:$G(FILE(3))="" FILE(3)=8
 S %HBRY="" D UCI
 I $E(%S,$L(%S))="?"!($E(%S)="?") D  G PSKNU
 .N SHEM,POS
 .I $E(%S)="?" S %S=$E(%S,2,$L(%S))
 .E  S %S=$E(%S,1,$L(%S)-1)
 .K ^TEMPi($P) S N="" F  S N=$O(@FILE@(N)) Q:N=""  S OK=1 D  I OK S ^TEMPi($P,N)=SHEM
 ..S SHEM=$P($G(^(N)),RZD)
 ..I $L(%S)>$L(SHEM) S OK=0 Q
 ..;;F I=1:1:$L(%S) I '$F(SHEM,$E(%S,I)) S OK=0 Q
 ..S POS=0
 ..F I=1:1:$L(%S) S POS=$F(SHEM,$E(%S,I),POS) I 'POS S OK=0 Q
 S %S=$TR(%S,",.;/()-","       ")
 S SHEM1=$P(%S," ",$L(%S," "))
 S SHEM2=$P(%S," ",$L(%S," ")-1) ;_" "
 D HIPUS(SHEM1)
 I SHEM2'?.P D
 .K ^TEMPi1($P) S MAC1="^TEMPi($P)",MAC2="^TEMPi1($P)" D ^%S1GC1 K ^TEMPi($P)
 .D HIPUS(SHEM2)
 .S N="" F  S N=$O(^TEMPi($P,N)) Q:N=""  I '$D(^TEMPi1($P,N)) K ^TEMPi($P,N)
 .K ^TEMPi1($P)
 Q:$D(P3PSK)
PSKNU S MAC="^TEMPi($P)" K %L1 S %L1("EU")=2,%L1("BE")=$G(FILE(3),8) ;;,%L1("NGR")=22
 ;S %L1("US")="$G(@(FILE_""(%NXN)""))_"" ""[SHEM2"
 D HZG
 D ^%L1NU
 I FLAG'="" K ^TEMPi($P) G EP
 S STRING=INDEX
 K ^TEMPi($P)
EP K %INV S %SAY="                ++24,60,HH" X %XMSG
 K %L3MBGSI Q
END Q
CREAT ;
 S %SAY="...oznd `p " X %XMSGN N %I
 I $E(FILE)'="^" S FILE="^"_FILE D UCI
 K @(FILE_"i")
 S STRING="",%I=0 I $D(^TABLs($E(FILE,2,8),"RZD")) S RZD=^("RZD")
 S:'$D(RZD) RZD="*"
 F  S STRING=$O(@(FILE_"(STRING)")) Q:STRING=""  D
 .I FILE="^NAME",$L($G(^(STRING,1))) D IND(^(1)) Q
 .I $D(@(FILE_"(STRING)"))#2 D IND(^(STRING))
 Q
IND(TOH) ;
 N %ST,IN,IN1,I,JJ S %ST=$TR(TOH,",.;""()-/","        ")
 F I=1:1:$L(%ST," ") S IN=$P($P(%ST," ",I),RZD) I IN'="" D
 .S:IN>0 IN=+IN I IN?1N.N!(IN?1U.U) S IN1=IN
 .E  S IN1="" F JJ=1:1:$L(IN) S IN1=$E(IN,JJ)_IN1
 .S @(FILE_"i(IN1,STRING)")="" S %I=%I+1 I '(%I#100) W "."
 Q
UCI ;
 Q:FILE["["
 I $D(^TABLs($E(FILE,2,8),"UCI")) S FILE("UCI")=^("UCI")
 I $D(FILE("UCI")) S FILE="^["""_FILE("UCI")_"""]"_$P(FILE,"^",2)
 Q
HZG ;
 S:'$D(RZD) RZD="*" N RZDO S RZDO=RZD I $G(%RZDF)'="" S RZD=%RZDF
 N FL0 S FL0=$E(FILE,2,100) I FL0["]" S FL0=$P(FL0,"]",2)
 Q:FL0=""
 I $L($G(%SCRN)),$D(^TABLs(FL0,"HZG",%SCRN))#2 S %L1("TXT1")=^(%SCRN) S:$D(^TABLs(FL0,"SET"))#2 %L1("SET")=^("SET") S:$D(^TABLs(FL0,"HZGKOT",%SCRN))#2 %L1("T1")=^(%SCRN) G M1
 I $D(^TABLs(FL0,"HZG"))#2 S %L1("TXT1")=^TABLs(FL0,"HZG") S:$D(^TABLs(FL0,"SET"))#2 %L1("SET")=^("SET") S:$D(^TABLs(FL0,"HZGKOT"))#2 %L1("T1")=^("HZGKOT")
 I '$D(^TABLs(FL0,"HZG")) S %L1("TXT1")="$P($G(@FILE@(%NXN)),"""_RZD_""")<>"_FILE(2)_"H\/$S(FILE'=""^word"":%NXN,1:$$INV^%L1FRM(%NXN))<>"_FILE(1)
M1 S RZD=RZDO
 I $D(^TABLs(FL0,"FIRST"))#2 S %L1("FIRST")=^TABLs(FL0,"FIRST")
 I $L($G(%SCRN)),$D(^TABLs(FL0,"FIRST",%SCRN)) S %L1("FIRST")=^TABLs(FL0,"FIRST",%SCRN)
 I $L($G(FILE(6))) S %L1("US")=$G(%L1("US"),1)_"&("_FILE(6)_")" Q
 I $L($G(%SCRN)),$D(^TABLs(FL0,"US",%SCRN)) S %L1("US")=$G(%L1("US"),1)_"&("_^TABLs(FL0,"US",%SCRN)_")" Q
 I $D(^TABLs(FL0,"US"))#2 S %L1("US")=$G(%L1("US"),1)_"&("_^TABLs(FL0,"US")_")" Q
 Q
HIPUS(SHEM) ;
 N JJ,N,N1
 I $P(SHEM," ")?1U.U!($P(SHEM," ")?1N.N) S N=SHEM
 E  S N="" F JJ=1:1:$L(SHEM) S N=$E(SHEM,JJ)_N
 K ^TEMPi($P) S N1=N
 I '$D(@(FILE_%L3MBGSI))!($G(%TO)="R") S %SAY=" belhw oekcr oizndl `p " X %XMSGV H 1 D CREAT
 I $L(N1) I $D(@(FILE_%L3MBGSI_"(N1)"))>9 S JJ="" F  S JJ=$O(@(FILE_%L3MBGSI_"(N1,JJ)")) Q:JJ=""  S ^TEMPi($P,JJ)=$G(@FILE@(JJ))
 F  S N1=$O(@(FILE_%L3MBGSI_"(N1)")) Q:N1=""  Q:$$NOMATH(N1,N)  S JJ="" F  S JJ=$O(@(FILE_%L3MBGSI_"(N1,JJ)")) Q:JJ=""  S ^TEMPi($P,JJ)=$G(@FILE@(JJ)) ;""
 Q
NOMATH(N1,N) ;
 I $E(N1,1,$L(N))'=N Q 1
 Q 0

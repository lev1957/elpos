P1JOB ;                     [ 16.06.10 09:36 ] [ 11.07.07 17:45 ] [ 27.03.07 11:01 ]
 K ^STLOOP D ^%L1C,^P1IN I '$D(P3LOADPC) X %chista
 N FLUP S FLUP="p1uptime"
 I $$^%L1ZOS(2,FLUP)
 ;ZSY "uptime > "_FLUP H 1
 D SRV^P1PRMN
 ;I $$^%L1ZOS(10,FLUP)>-1 D
 .O FLUP:(READONLY:REWIND) U FLUP
 .R A C FLUP S ZMANUP=$P($P(A," up ",2),",")
 .S MINUP=$$SPA^%L1FRM(ZMANUP) Q:MINUP'["min"
 .I MINUP[":" S MINUP=$P(MINUP,":")*24+$P(MINUP,":",2)
 .I $P($H,",",2)-$G(^P1INIT(+$H))>(MINUP*60) K ^P1INIT(+$H)
 ;
 I $D(^VIEWONLY) D
 .F N=1:1:999 S ^FLAG(N)=255
 ;;I $D(^P1NOGIB) D ^P1NOGIB K ^P1NOGIB
 I '$D(^VIEWONLY) D
 .I '$D(^P1HL2) J NOSAY^P1CHL
 .I $G(^LEV) J ^LEVR1(^LEV,$G(^LEV("LP")),$G(^LEV("LP","SUG")))
 .J ^P1PCDOS
 .D
 ..N PORT S PORT="" F  S PORT=$O(^PL("ADSL",PORT)) Q:PORT=""  D
 ...J single^%L2SRV1(PORT,6)
 .I $G(^PL("REMOTE","IN")) J ^P1RDREM(^PL("REMOTE","IN"))
 .J ^P3INOUT1
 .S N="" F  S N=$O(^PLUK(N)) Q:N=""  I $D(@$$^W4DEV@(N)) D
 ..I ^PLUK(N)<0 J ^P1IR1(N)   ;;; ***************
 ;D ^P1PRMT
 F I=-99:1:-1 K ^[$$^%L1GLD]pc(I)
 K ^[$$^%L1GLD]pc(54)
 N GLOB ;;D ^P1PCH
 S GLOB="^P1SETA" D CRSETAI^P1SETA,CREZRI^P1EZR
 I $G(^PLUK(%L3MYDVN,"DISP")),^("DISP")'=54 O ^("DISP") U ^("DISP") W " ",$C(27)_"[2J"
 I $G(^PLUK(%L3MYDVN,"DISP")),^("DISP")=54,$$^%L1T2P(" "_$C(27)_"[2J")
 I '$D(^PARPROT1) D
 .N N,N1,PAR,A
 .S N="" F  S N=$O(^PARPROT(N)) Q:N=""  D
 ..S N1="" F  S N1=$O(^PARPROT(N,N1)) Q:N1=""  D
 ...S A=$G(^(N1)) S PAR=$P(A,"\") Q:PAR=""
 ...S ^PARPROT1(PAR,N_$TR($J($E(N1,1,5),5)," ",0))=A
 ;
 I '$D(^P1SL(9999)) S ^P1SL(9999)="dpznda"
 I $G(^PL("MATB")),'$D(^P1SUGM) D
 .S ^P1SUGM(1)="1.000\lwy\g""y\@@!"
 ;;I $G(^PLUK)["MLY" J ^PLUPDT:64
 K ^zms($P) S ^r($J)=1,^zms($P)="^P1POP" K ^P1MDPF
TV S N="" F  S N=$O(^PLUK(N)) Q:N=""  I $G(^PLUK(N,"LP")) S PORT=^("LP") D JPC(PORT)
 I $D(^P1PRM("MDPMSL")) N I F I=1:1:$L($G(^P1PRM("MDPMSL")),",") S PORT=$P(^P1PRM("MDPMSL"),",",I) S:PORT<-1 PORT=-PORT D JPC(PORT)
 S N="" F  S N=$O(^P1PRM("MDP",N)) Q:N=""  S PORT=$P($G(^(N)),"\",3) I PORT D JPC(PORT)
 I $G(^LEV("LP")) D JPC(^LEV("LP"))
 I '$D(^P1INIT(+$H)),'$D(P3LOADPC) D ^P1INIT S ^P1INIT(+$H)=$P($H,",",2)
 I $E(%TYPCRT,1,3)="VT5",'$D(P3LOADPC) W $C(17,27,91)_"?108h",$C(27,91)_"?35h" ;-- NUM LOCK(DECNUMLK),HEB (DECHEBM)
 Q
JPC(PORT) ;
 Q:$D(^VIEWONLY)
 S PORTN=PORT ;$G(^PORT(PORT)) Q:PORTN=""
 Q:PORT<3  Q:PORT=54
 J JPC^P1PC(PORTN)
 Q

P1CHL ;  [ 16.01.04 11:35 ] [ 22.10.01  2:15 PM ] [ 003/24/00 12:31 PM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
BG K (NOSAY) D ^%L1C Q:$D(^P1HL1)
 I '$D(NOSAY) D
 .X %chista
 .S %SAY=" ... belhw znwdl oznd `p` " X %XMSGV
 S LKH="" F  S LKH=$O(^P1LHB(LKH)) Q:LKH=""  D
 .I '$D(NOSAY) U 0 W !,LKH
 .S HB="" F  S HB=$O(^P1LHB(LKH,HB)) Q:HB=""  D CRLH(LKH,HB,"^P1HL1")
 ;
 S MAC1="^P1HL1",MAC2="^P1HL2" D ^%S1GC1
 S LKH="" F  S LKH=$O(^P1HL1(LKH)) Q:LKH=""  D
 .S HZM="" F  S HZM=$O(^P1HL1(LKH,HZM)) Q:HZM=""  I $D(^P1HL2(LKH,HZM,"HSB"))!($G(^P1HL2(LKH,HZM))<58134) K ^P1HL2(LKH,HZM)
 Q
CRLH(LKH,HB,GLOB) ;
 N A S A=$G(^P1LHB(LKH,HB))
 S HZM1=$P(A,"\"),HZM2=$P(A,"\",2),DTH=$P(A,"\",8) D CR(LKH,HZM1,HZM2,HB,GLOB) D
 .S LK="" F  S LK=$O(^P1LHB(LKH,HB,LK)) Q:LK=""  S HZM1=$P($G(^(LK)),"\"),HZM2=$P($G(^(LK)),"\",2) D CR(LK,HZM1,HZM2,HB,GLOB)
 Q
CR(LKH,HZM1,HZM2,HB,GLOB) ;
 N A,N S N=$S(HZM1>1:HZM1-1,1:"") F  S N=$O(@GLOB@(LKH,N)) Q:N=""  Q:N>HZM2  D
 .S A=$G(^(N)) I A>DTH Q
 .I '$D(^P1HZ(N,"CB","ASR")) Q
 .S ^P1HL1(LKH,N,"HSB")=HB
 .K ^P1HL2(LKH,N)
 .S ^KLIN("H",HB,LKH,N)=""
 Q
CLEAR ;
 K ^P1HL2
 S LKH="" F  S LKH=$O(^P1HL1(LKH)) Q:LKH=""  D
 .S HZM="" F  S HZM=$O(^P1HL1(LKH,HZM)) Q:HZM=""  K ^P1HL1(LKH,HZM,"HSB")
 S N="" F  S N=$O(^KLIN("H",N)) Q:N=""  S A=$G(^(N)) K ^KLIN("H",N) S ^(N)=A
 Q
NOSAY S NOSAY="" G BG

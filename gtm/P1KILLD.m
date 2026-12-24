P1KILLD ; [ 19.04.07 10:42 ] [ 04.05.06 09:25 ] [ 30.04.06  3:58 PM ] [
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 X %chista
 S %SAY=" ! oeikx`l mipezp qiqa wizrdl `p dlert revia iptl ++8,65,HH,I,R" X %XMSG
 I '$$^P1SSM(3) Q
 X %chista
ZD S %GET="jix`z cr mipezp wegnl++3,70,HH#++8,D,I" D ^%L1GET Q:%S=""!(%TO="END")
 K %Q S %Q("Z")="geha dz` " D N^%S2ASK I 'YES G ZD
 ;
 S DAT2=%S,DT2=$$^%L1DC(DAT2,3)
 S ^P1KILLD(DT2)=$H
 ;
 S %SAY=" ... oznd `p` " X %XMSGN
 S %YY=5,%XX=5 X %POSIC
 ;
 K ^STATIS,^P1HZER,^P1JRN,^VIZ,^VIZA,^VIZH
 ;
 S DT="" F  S DT=$O(^P1H(DT)) Q:DT=""  Q:DT>DT2  D
 .S DAT=$$^%L1DC(DT,2)
 .;
 .U 0 W !,$$^%L1DC(DT,1)
 .S N="" F  S N=$O(^P1H(DT,N)) Q:N=""  D
 ..K ^P1HI(N,DT),^P1HI0(N,DT)
 ..K ^P1HZ(N),^P1HZ0(N)
 ..K ^P1MLZ(N),^P1HL1I(N),^P1HL2I(N)
 .
 .K ^Z(DT)
 .K ^Z1(DAT)
 .K ^TOT(DAT)
 .K ^PLUTOT(DAT)
 .K ^P1H(DT),^P1H0(DT)
 ;
 ;;S N1="" F  S N1=$O(^KLIN("DT",N1)) Q:N1=""  D
 .S DT="" F  S DT=$O(^KLIN("DT",N1,DT)) Q:DT=""  Q:DT>DT2  K ^KLIN("DT",N1,DT)
 ;
 S N="" F  S N=$O(^P1TZ(N)) Q:N=""  D
 .I $P(^(N),"\",8)'>DT2 K ^P1TZ(N)
 ;
 S N="" F  S N=$O(^TRANL(N)) Q:N=""  D
 .N A,H,DT S A=$G(^(N)),H=$P(A,"^")
 .I ($P(H,",")-($P(H,",",2)<20000))'>DT2 K ^TRANL(N)
 ;
 S N="" F  S N=$O(^DUMP(N)) Q:N=""  D
 .I $$^%L1DC($P(^(N),"|",7),3)'>DT2 K ^DUMP(N)
 ;
 S N="" F  S N=$O(^P1HL(N)) Q:N=""  D
 .S N1="" F  S N1=$O(^P1HL(N,N1)) Q:N1=""  I ^(N1)'>DT2 K ^P1HL(N,N1),^P1HL0(N,N1)
 ;
 S N="" F  S N=$O(^P1HL1(N)) Q:N=""  D
 .S N1="" F  S N1=$O(^P1HL1(N,N1)) Q:N1=""  I ^(N1)'>DT2 K ^(N1)
 ;
 S N="" F  S N=$O(^P1HL2(N)) Q:N=""  D
 .S N1="" F  S N1=$O(^P1HL2(N,N1)) Q:N1=""  I ^(N1)'>DT2 K ^(N1)
 ;
 S N="" F  S N=$O(^P1HL3(N)) Q:N=""  D
 .S N1="" F  S N1=$O(^P1HL3(N,N1)) Q:N1=""  I ^(N1)'>DT2 K ^(N1)
 ;
 S N="" F  S N=$O(^P1LHB(N)) Q:N=""  D
 .S N1="" F  S N1=$O(^P1LHB(N,N1)) Q:N1=""  I $P(^(N1),"\",7)'>DT2 K ^(N1)
 ;
 S N="" F  S N=$O(^TIPMZ(N)) Q:N=""  D
 .I $P(N,"^")'>DT2 K ^TIPMZ(N)
 ;
 S N="" F  S N=$O(^DUMP1(N)) Q:N=""  I $E(N,1,5)'>DT2  D
 .K ^DUMP1(N)
 ;
 S DT="" F  S DT=$O(^P1HBI(DT)) Q:DT=""  Q:DT>DT2  D  K ^P1HBI(DT)
 .S N="" F  S N=$O(^P1HBI(DT,N)) Q:N=""  K ^P1HB(N),^P1HB0(N)
 ;
 S DT="" F  S DT=$O(^P1HB2I(DT)) Q:DT=""  Q:DT>DT2  D  K ^P1HB2I(DT)
 .S N="" F  S N=$O(^P1HB2I(DT,N)) Q:N=""  K ^P1HB2(N),^P1HB20(N)
 ;
 S DT="" F  S DT=$O(^P1HB5I(DT)) Q:DT=""  Q:DT>DT2  D  K ^P1HB5I(DT)
 .S N="" F  S N=$O(^P1HB5I(DT,N)) Q:N=""  K ^P1HB5(N),^P1HB50(N)
 ;
 S DT="" F  S DT=$O(^P1TMI(DT)) Q:DT>DT2  Q:DT=""  D  K ^P1TMI(DT)
 .S N="" F  S N=$O(^P1TMI(DT,N)) Q:N=""  K ^P1TM(N)
 ;
 ;;S N="" F  S N=$O(^KLF(N)) Q:N=""  D
 .S KPMH=0,KPMZ=0
 .S N1="" F  S N1=$O(^KLF(N,N1)) Q:N1=""  D
 ..S N2="" F  S N2=$O(^KLF(N,N1,N2)) Q:N2=""  D
 ...I N1="CB" D
 ....S A=$G(^(N2))
 ....I $$^%L1DC($P(A,"\",4),4)'>DT2 K ^KLF(N,N1,N2)
 ...I N1="H" D
 ....S A=$G(^(N2))
 ....I $$^%L1DC($P(A,"\",4),4)'>DT2 K ^KLF(N,N1,N2)
 ...I N1="KP" D
 ....I $$^%L1DC($E(N2,1,6),4)'>DT2 K ^KLF(N,N1,N2)
 Q

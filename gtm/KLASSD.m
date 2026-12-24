KLASSD ; "KPM" (HAIAVIM)        [ 12.02.19 15:07 ] [ 31.12.10 15:50 ] [ 01.05.10 13:43 ] 
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY)
BG K  D ^%L1C
 S CODPAY="0D",CODBUY="0H" S UCI=^UCI
 X %chista S %SAY=" zegewl uaew oewiz " X %XMSGV
Z0 S %RNG("V")="LKH",%RNG="gewl++3,70,HH#++10,E,I" D RR^%L1RNG Q:%TO="END"
Z S %GET=" uaewd lk oewizl <ENTER> e` YYMM dxeva oewizl ycege dpy qipkdl `p ++6,78,HH#++4,E,I"
 D ^%L1GET Q:%TO="END"  S YYMM=%S S %HBRY=""
 S %SAY=$S(YYMM="":"dtewzd lk",1:"{}"_$E(YYMM,1,2)_"{} dpy {}"_$E(YYMM,3,4)_"{} yceg")_"l zegewl uaew oewiz ++12,60,HH,,,R" X %XMSG
 K %GETIN D IS^%L1GET G:'YES Z
 I $G(^PLUK)["MLY" D
 .K %Q S %Q("Z")=" i`lna zeca`p zeipeayg yetig rval "
 .S %Q("Y")=24,%Q("X")=20,%Q("U")="k" D ^%S2ASK Q:'YES
 .D BDIKAML
 S %XX=0,%YY=14 X %POSIC
 S N="" F  S N=$O(^KLF(N)) Q:N=""  D
 .I ADLKH,$TR(N,"-","")<$TR(MELKH,"-","")!($TR(N,"-","")>$TR(ADLKH,"-","")) Q
 .W !,N
 .S DT="" I YYMM="" K ^KLF(N,"KPM") S $P(^LKH(N,2),"*",4)=0
 .E  K ^KLF(N,"KPM",YYMM)
 .I $D(^KLPTCH(N)) D
 ..S YYMMPT=$P(^(N),"*",3) I YYMMPT?4N,YYMM=""!(YYMM=YYMMPT) D
 ..S ^KLF(N,"KPM",YYMMPT)=$P(^KLPTCH(N),"*",1,2)
 ..I YYMM="" S $P(^LKH(N,2),"*",4)=$P($G(^LKH(N,2)),"*",4)+$P(^KLPTCH(N),"*",1)-$P(^KLPTCH(N),"*",2)
 .;
 .;
 .S DT="" F  S DT=$O(^KLF(N,"KP",DT)) Q:DT=""  Q:YYMM'=""&($$YYMM^W4DTL(DT)'=YYMM)  S ^(DT)=0 D
 ..N FYYMM S FYYMM=$$FYYMM^W4DTL(DT)
 ..N FDAT S FDAT=$$FULL^W4DTL(DT)
 ..N FDT S FDT=$$DT^W4DTL(DT)
 ..S CD="" F  S CD=$O(^KLF(N,"KP",DT,CD)) Q:CD=""  D
 ...S NM="" F  S NM=$O(^KLF(N,"KP",DT,CD,NM)) Q:NM=""  I NM D
 ....Q:+$P(^(NM),"\")=+$P(^(NM),"\",2)
 ....S COD=$P(NM,"-",4) S:COD=1 COD=$P(NM,"-",5)
 ....I CD="CB",NM=2 ;
 ....S SUM=$S(CD="TH"!(CD="H")!(CD="HZ"):$P(^(NM),"\",2),CD="TSHL"!(CD="CB")!(CD="TZ"):+^(NM),1:0)
 ....I CD="CB" S COD=CODPAY
 ....I CD="H" S COD=CODBUY
 ....I CD="HV",$P(^(NM),"\") S SUM=$P(^(NM),"\"),COD=CODPAY
 ....I CD="HV",$P(^(NM),"\",2) S SUM=$P(^(NM),"\",2),COD=CODBUY
 ....I (CD="TH")!(CD="H")!(CD="HZ") D
 .....S $P(^KLF(N,"KPM",FYYMM),"*",1)=$P($G(^KLF(N,"KPM",FYYMM)),"*",1)+SUM
 .....;;S ^KLF(N,"KP",FDAT)=$G(^KLF(N,"KP",FDAT))+SUM
 .....;;S ^KLIN(CD,NM)=N,^KLIN("DT",CD,FDT)=NM
 .....I $G(^P1PRM("ITRAHZ")) I FDT'>$H S $P(^LKH(N,2),"*",4)=$P($G(^LKH(N,2)),"*",4)+SUM
 ....I (CD="TSHL")!(CD="TZ")!(CD="CB")!(CD="MS") D
 .....S $P(^KLF(N,"KPM",FYYMM),"*",2)=$P($G(^KLF(N,"KPM",FYYMM)),"*",2)+SUM
 .....;;S ^KLF(N,"KP",FDAT)=$G(^KLF(N,"KP",FDAT))-SUM
 .....I $G(^P1PRM("ITRAHZ")),FDT'>$H D
 ......S $P(^LKH(N,2),"*",4)=$P($G(^LKH(N,2)),"*",4)-SUM
 ;
 S N="" F  S N=$O(^W4HB(N)) Q:N=""  D
 .S NOM=$G(^(N)) Q:'NOM
 .I $G(^KLIN("H",N)),^(N)'["W" S ^(N)=^(N)_"W"_NOM
 ;
 W !! S %GET=" <ENTER> . mlyed oewiz " D N^%L1GET
 I YYMM'="",$G(^P1PRM("ITRAHZ")) D M G BG
 I '$G(^P1PRM("ITRAHZ")) D M1 G BG
 Q
 ;
BDIKAML ;
 Q:$G(^PLUK)'["MLY"
 N SHN,STR,TSTR,SG,TD,LKH,PRT,DT,DT2,DT3,I
 S MLY=^UCI("MLG")
 S SHN="" F  S SHN=$O(^[MLY]MLY(SHN)) Q:SHN=""  D
 .S STR="" F  S STR=$O(^[MLY]MLY(SHN,STR)) Q:STR=""  D
 ..S TSTR="" F  S TSTR=$O(^[MLY]MLY(SHN,STR,TSTR)) Q:TSTR=""  D
 ...S TD="" F  S TD=$O(^[MLY]MLY(SHN,STR,TSTR,2,TD)) Q:TD=""  D
 ....Q:$P(TD,"-",2)="009"
 ....S A=$G(^(TD)),HB=+$P(A,"*",14),LKH=$P(A,"*",2) Q:'HB!'LKH  D
 .....I $G(ADLKH),$TR(LKH,"-","")<$TR(MELKH,"-","")!($TR(LKH,"-","")>$TR(ADLKH,"-","")) Q
 .....S N="",OK=0 F  S N=$O(^KLF(LKH,"KP",N)) Q:N=""  I $D(^KLF(LKH,"KP",N,"H",HB)) S OK=1 Q
 .....Q:OK
 .....S PRT="",SHUM=0 F  S PRT=$O(^[MLY]MLY(SHN,STR,TSTR,2,TD,PRT)) Q:PRT=""  D
 ......S SHUM=SHUM+$P(^(PRT),"*",5)
 .....S DT=$P(A,"*"),DT2=$$^%L1DC(A,2)
 .....F I=1:1 S DT3=$$CR^W4DTL(DT2)_$TR($J(I,4)," ",0) Q:'$D(^KLF(LKH,"KP",DT3))
 .....I YYMM'="",$$YYMM^W4DTL(DT3)'=YYMM Q
 .....;;S ^KLF(LKH,"KP",DT3,"H",HB)="\"_SHUM
 .....S ^KLIN("H",HB)=LKH,^KLIN("DT","H",$$^%L1DC(DT,3))=HB
 .....I $P($G(^KLF),"\",2)<HB S $P(^KLF,"\",2)=HB
 Q
 ;ITRA LKH --> MLY
M S %GET=" 99 - zegewl zexzi oewiz xey`l " D N^%L1GET Q:%S'=99
M1 S UCI=^UCI S N="" F  S N=$O(^KLF(N)) Q:N=""  D
 .I $G(ADLKH),$TR(N,"-","")<$TR(MELKH,"-","")!($TR(N,"-","")>$TR(ADLKH,"-","")) Q
 .I $G(^P1PRM("ITRAHZ")) D
 ..S $P(^LKH(N,2),"*",4)=0 D
 ...S DM="" F  S DM=$O(^KLF(N,"KPM",DM)) Q:DM=""  S IT=^(DM) S $P(^LKH(N,2),"*",4)=$P($G(^LKH(N,2)),"*",4)+IT-$P(IT,"*",2)
 .I '$G(^P1PRM("ITRAHZ")) D
 ..N STRING,DAT0
 ..S STRING=N,DAT0=$$^%L1DC($H,2) D ^KLOST
 ..S $P(^LKH(N,2),"*",4)=ITRA0
 Q
TZTH ;--- TZ,TH FROM KLF0
 S LK="" F  S LK=$O(^KLF0(LK)) Q:LK=""  D
 .S DT="" F  S DT=$O(^KLF0(LK,"KP",DT)) Q:DT=""  D
 ..S SUG="" F  S SUG=$O(^KLF0(LK,"KP",DT,SUG)) Q:SUG=""  I SUG="TH"!(SUG="TZ") D
 ...S ND="" F  S ND=$O(^KLF0(LK,"KP",DT,SUG,ND)) Q:ND=""  D
 ....S ^KLF(LK,"KP",DT,SUG,ND)=^KLF0(LK,"KP",DT,SUG,ND)
 Q
TZTH1 ;--- TZ,TH FROM KLF0
 S LK="" F  S LK=$O(^KLF0(LK)) Q:LK=""  D
 .F SD="TZ","TH" D
 ..I $D(^KLF0(LK,SD)) D
 ...S MAC1="^KLF0(LK,SD)",MAC2="^KLF(LK,SD)" D ^%S1GC1
 ...S MAC1="^KLF0(LK,SD_""P"")",MAC2="^KLF(LK,SD_""P"")" D ^%S1GC1
 Q
 
 

%L1PCL ; PRINT TAVLAOT    [ 18.01.06 18:08 ] [ 03.11.02  2:36 PM ] [ 10/24/2002 12:04 PM ]
 ;INP - %MBP("PAR"),%MBP("VGR"),%MBP("NGR"),%MBP("LG"),%MBP("PG")
 ;      %MBP("REF"),COLG
 ;      %L1PCL("TOT") - SIKUMIM BILVAD
 ;      %L1PCL("KOTNO") - LELO KOTERET
 ;      %L1PCL("PCNO") - LELO HADPASA
 ;
 I '$D(%POSIC) D ^%L1C
 N JJ,NPG,PG,%PROV,%GR,XX0,X1,X2,Y1,Y2
 N %HBRY S %HBRY=""
 S NPG=1,PG(1)=0 ;W %HBR
 ;
BEG D INIT
 D PS
END Q
 ;
PS ;
 S %PROV=X1,%II=1 K %GR
 F JJ=1:1:COLG D
 .S %MBP("DL",JJ)=$S(%MBP("D",JJ)>$L(%MBP("Z",JJ)):%MBP("D",JJ),1:$L(%MBP("Z",JJ)))
 .I %PROV+%MBP("DL",JJ)>X2 S %GR(%II)=JJ-1,%II=%II+1,%PROV=X1
 .S %PROV=%PROV+%MBP("DL",JJ)+1
 .Q
 I '$D(%GR(1)) S %GR(1)=COLG,%II=1
 I %II>1 I %GR(%II-1)<COLG S %GR(%II)=COLG
 S COLS=RSCR
KOT ; -------------------------- KOTERET
 I $D(%L1PCL("KOTNO")) G PC ; ---------  NO TYPE HEADER
 D INT^%T W "  "_%TIM_"  "_$$^%L1DC($H,1)_$TR($$^%L1HB(" : dqtcd onf "),TS0,TSS),!
KOT2 S I=0 I $D(%MBP("KOT")) X %MBP("KOT")
 W !!,?X1 F %II=1:1 Q:'$D(%GR(%II))  D  W !?X1
 .F JJ=%GR(%II):-1:$G(%GR(%II-1))+1 W $J($TR($$^%L1HB(%MBP("Z",JJ)),TS0,TSS),%MBP("DL",JJ))," "
 .W !?X1 F JJ=%GR(%II):-1:$G(%GR(%II-1))+1 D
 ..W $TR($J("",%MBP("DL",JJ))," ","=")," "
 Q:$D(%L1PCL("PCNO"))  ;NO TYPE
PC D P
 S END=0 I NOD'="" D:'$G(USTR)  Q:END  S %SHL=$G(%SHL)+1 W # G KOT2
 .U 0 R !,"<>",A I A="."!(A="u") S END=1
 I EOP S I=0 Q
 Q
P ;
 N %NODOLD
 I '$D(%L1PCL("USL")) S %L1PCL("USL")=1
 S BEG=1,EOP=0 F  S %NODOLD=$G(NOD) S NOD=$O(@%MBP("REF")) Q:NOD=""  D  Q:EOP
 .X:$D(%L1PCL("DO")) %L1PCL("DO")
 .I @%L1PCL("USL") S:'$D(%L1PCL("TOT")) I=I+1 X:$D(MRKV("KOT"))&BEG MRKV("KOT") S:BEG BEG=0 W:'$D(%L1PCL("TOT")) !?X1 D PG
 .I @%L1PCL("USL") I I+%II+1>COLS S EOP=1
 Q
PG ;
 F %II=1:1 Q:'$D(%GR(%II))  D  W:'$D(%L1PCL("TOT")) !?X1 S I=I+1
 .F J=%GR(%II):-1:$G(%GR(%II-1))+1 D
 ..X MRKV(J) Q:$D(%L1PCL("TOT"))
 ..S RKV=$TR($E(RKV,1,%MBP("DL",J)),TS0,TSS)
 ..W $S('$D(%MBP("DR",J)):$J($$^%L1HB(RKV),%MBP("DL",J)),1:$J(RKV,%MBP("DL",J),%MBP("DR",J)))," "
 Q
 ;-
INIT S RZD=$G(%MBP("RZD"),"\") D ^%L1TS
 I '$G(USTR) S TSS=TS0
 S X1=$G(%MBP("LG"),5)
 S X2=$G(%MBP("PG"),78)
 S Y1=$G(%MBP("VGR"),0)
 S Y2=$G(%MBP("NGR"),22)
 S RSCR=Y2-Y1
 S %SHL=$G(%SHL,1),SH=0
 S NOD=""
 Q

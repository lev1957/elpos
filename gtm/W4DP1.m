W4DP1 ;   [ 27.01.26 11:59 ] [ 05.11.25 04:19 ] [ 27.10.23 05:26 ] 
 N (JB,%REM,%ARG,SGIRATJOM,DOCH,DISP)
 G M
 ;
TV S P1TV=""
M N (JB,%REM,%ARG,SGIRATJOM,DOCH,DISP,P1TV,NS,NS1,SUGP,SUGP1,MEPAR,MEPAR1,ADPAR,ADPAR1,SUGDOH,MEDAT,ADDAT,MIUN,SET,SUMK,SUMHN,SHUM,SLMAM,CAI,SAI,CNT)
 D ^W4IN D ^%W1ARG
 D KILL^%W1PRM("COMPDAT")
 D KILL^%W1PRM("MANYREPS")
 ;
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S SET=$G(SET,2)
 S NS=$G(NS)
 I 'NS S NS=""
 S NS1="" I NS S NS1=$G(@$$^W4GL("P1SET")@(NS))
 S SUGP=$G(SUGP)
 I 'SUGP S SUGP=""
 S SUGP1="" I SUGP S SUGP1=$G(@$$^W4GL("PARSUG")@(SUGP))
 S MEPAR=$G(MEPAR)
 S MEPAR1="" I MEPAR S MEPAR1=$$SHEM^W4P(MEPAR)
 S ADPAR=$G(ADPAR)
 S ADPAR1="" I ADPAR S ADPAR1=$$SHEM^W4P(ADPAR)
 S SUGDOCH=$G(SUGDOCH)
 S DAT01=$$^%L1DC(MEDAT,2)
 S DAT1=MEDAT
 S DAT02=$$^%L1DC(ADDAT,2)
 S DAT2=ADDAT
 ;
 K @$$^W4MAIN("VRM")
 ;
 S SET=$G(SET,2)
 ;
 I SET'=5&'$D(P1DSHL)&'$D(P1KTV)&'$D(P1LAK)&'$D(P1KVLAK)&'$$SGYOM D  G D
 .D:SET=2 CLPLU
 .D:SET'=2 PLUHZ
 .D ALL($$^W4GL("PLUTOT")) ; --> ^VRM
 ;
 D FRMVC
 ;
D S N="",I=0,(SUMK,SHUM,SUMHN,CAI,SAI,CNT)=0
 S TEMP=$$^W4MAIN("TEMP")
 S TEMP1=$$^W4MAIN("TEMP1")
 S VRM=$$^W4MAIN("VRM")
 K @TEMP,@TEMP1
 ;
 S (SREV,SAL,SHUMAL)=0
 ;
 I SET'=4!$D(REVAH) D
 .S N="" F  S N=$O(@VRM@(N)) Q:N=""  D FRM
 ;
 N IND
 S N="" F  S N=$O(@TEMP@(N)) Q:N=""  D
 .N A S A=$G(^(N))
 .N CD,CD1 S CD=$P(A,"\"),CD1=CD
 .N NM,NM1 S NM=$P(A,"\",2),NM1=NM
 .D
 ..I CD["-T" S CD1=$P(CD,"-"),NM1=NM_" (z)",CD=CD+.000001 Q
 ..I $$DD^W4EZA(CD) S NM1=NM_" (`)" Q
 ..I $$DD^W4EZT(CD) S NM1=NM_" (w)" Q
 .N A1 S A1=$G(@TEMP@(N))
 .S $P(A1,"\")=CD1
 .S $P(A1,"\",2)=NM1
 .Q:$G(CD)=""
 .S @TEMP1@(CD)=A1
 ;
 K @TEMP S I=0,SLMAM=0
 S N="" F  S N=$O(@TEMP1@(N)) Q:N=""  D
 .S I=I+1
 .N A S A=$G(@TEMP1@(N))
 .S @TEMP@(I)=A
 ;
 K @TEMP1
 ;
 N DD S DD=$$^%L1DC(MEDAT,3)
 N AHMAM S AHMAM=$$MAMD^W4L(DD)
 S SLMAM=0
 F I=1:1 Q:'$D(@TEMP@(I))  D
 .I $G(SHUM) D
 ..N SUM S SUM=$P(@TEMP@(I),"\",5)
 ..S $P(^(I),"\",8)=$J(SUM*100/SHUM,2,2)
 ..N CD S CD=$P(^(I),"\")
 ..N LMAM S LMAM=SUM
 ..I '$$NOMAM^W4P(CD) S LMAM=$J(SUM*100/(100+AHMAM),2,2)
 ..S $P(@TEMP@(I),"\",7)=LMAM,SLMAM=SLMAM+LMAM
 .Q
 ;
 S SHUM=$J(SHUM,2,2)
 S CNT=SUMK-CAI
 I $D(REVAH) D
 .S SAHREV=""
 .I $G(SAL) S SAHREV=$J(SHUMAL-SAL/SAL*100,2,2)
 ;
 K @$$^W4MAIN("VRM")
 K @$$^W4MAIN("VRM1")
 ;
 Q
 ;
 ;
FRM ;  ^VRM(JB,PRT) --> ^TEMP(JB,I)
 ; VRM= KAM*SUM*HNH
 ;------------------
 N ST,PAR,SUG,COLV,HNV,SUMV
 ;
 S PAR=N S:PAR[":" PAR=$P(PAR,":",2)
 Q:PAR=""
 ;
 S PAR=$$^W4CDSUPR(PAR)
 I $G(NS),'$D(@$$^W4GL("P1SET")@(NS,$P(PAR,"-"))) Q
 S ST=$G(@$$^W4MAIN("VRM")@(N)) Q:'ST
 S COLV=$P(ST,"*")
 S SUMV=$P(ST,"*",2)
 S HNV=$P(ST,"*",3)
 S SUMK=SUMK+COLV
 S SHUM=SHUM+SUMV-HNV,SUMHN=SUMHN+HNV
 ;
 I $$DD^W4EZA(PAR)!$$DD^W4EZT(PAR) D
 .S CAI=CAI+COLV,SAI=SAI+SUMV-HNV
 ;
 S:'COLV $P(ST,"*")=""
 S MH=$J($$MH^W4P(PAR),2,2) S:'MH MH=""
 I SET=5 S MH="",$P(ST,"*",2)="",COLV="",SHUM=0
 S I=I+1
 S @$$^W4MAIN("TEMP")@(I)=PAR_"\"_$$SHEM^W4P(PAR)_"\"_COLV_"\"_HNV_"\"_(SUMV-HNV)_"\"_MH_"\" ;_$S($D(@$$^W4GL("P1EZ")@(PAR)):"ztqez",1:"")
 ;
EFRM D:$D(REVAH)  Q
 .N A S A=$G(@$$^W4MAIN("TEMP")@(I))
 .S AL=$$ALUT(PAR)
 .N REV S REV=0
 .I AL S REV=$P(A,"\",5)-(AL*$P(A,"\",3))
 .S SREV=SREV+REV
 .S SAL=SAL+(AL*$P(A,"\",3))
 .I AL S SHUMAL=SHUMAL+$P(A,"\",5)
 .;                         PAR,SHEM,KAM      SUM,MH
 .S @$$^W4MAIN("TEMP")@(I)=$P(A,"\",1,3)_"\"_$P(A,"\",5,6)_"\"_$J(AL,2,2)_"\"_$J(REV,2,2)_"\"
 Q
 ;
 ;
ALUT(MUZAR) ;
 N N,ALUT,AHZ S ALUT=0
 S N="" F  S N=$O(@$$^W4GML("YZM")@(MUZAR,N)) Q:N=""  D
 .N A S A=$G(^(N))
 .S AHZ=$P(A,"\",2) I 'AHZ S AHZ=100
 .S ALUT=ALUT+(A*$$MHAL(N)*100/AHZ)
 Q $J(ALUT,2,2)
 ;
MHAL(N) Q $J($P($G(@$$^W4GLM("PARIT")@(N,3)),"*",4),3,3)
 ;
FRMVC ;  -- ^P1H -> ^P1HZ -->
 N MVC,TRH,LKH,PAR,HZM,KM,PARIT,OK
 K @$$^W4MAIN("VRM"),@$$^W4MAIN("MMM")
 S TRH=$$^%L1DC(DAT1,3)-1
 ;
 N DT2 S DT2=$$^%L1DC(DAT2,3)
 F  S TRH=$O(@$$^W4GL("P1H")@(TRH)) Q:TRH=""  Q:TRH>DT2  D
 .D PUT^%W1PRM("COMPDAT",$ZD(TRH,"DD.MM.YY"))
 .S HZM="" F  S HZM=$O(@$$^W4GL("P1H")@(TRH,HZM)) Q:HZM=""  D  D CLZ
 ..I $$^W4HZMH(HZM) Q
 ..I $$I^W4PIZUL(HZM) Q
 ..I $G(P1DSHL),+$G(@$$^W4ORD@(HZM,"TM"))'=P1DSHL Q
 ..I $D(P1DSHL),'$D(@$$^W4ORD@(HZM,"TM")) Q
 ..I $D(P1KTV),$$KTV^W4L($P(@$$^W4ORD@(HZM),"\"))_" "'[(P1KTV_" ") Q
 ..
 ..I $D(P1LAK) D  Q:'OK  S @$$^W4MAIN("MMM")@(HZM)=""
 ...S OK=0 Q:$D(@$$^W4MAIN("MMM")@(HZM))
 ...I $$NMB^W4HZMST(HZM)=P1LAK,$$^W4MSL(P1LAK) S OK=1 Q
 ...I $$NMB^W4HZMST(HZM)'=P1LAK D  Q:'OK
 ....I $$MSL^W4HZMST(HZM) Q
 ....I '$D(@$$^W4ORD@(HZM,"CB","ASR")) D  Q
 .....I $$LKHN^W4HZMST(HZM)=P1LAK S OK=1 Q
 ....N N S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","ASR",N)) Q:N=""  D  Q:OK
 .....I $P(^(N),"*")=P1LAK S OK=1 Q
 ..;
 ..I $D(P1KVLAK) D  Q:'OK  S @$$^W4MAIN("MMM")@(HZM)=""
 ...S OK=0 Q:$D(@$$^W4MAIN("MMM")@(HZM))
 ...N LAK S LAK=$$NMB^W4HZMST(HZM)
 ...I $$^W4MSL(LAK),$$SUGL^W4L(LAK)=P1KVLAK S OK=1 Q
 ...I $$^W4MSL(LAK) Q
 ...I '$D(@$$^W4ORD@(HZM,"CB","ASR")) D  Q
 ....S LAK=$$LKHN^W4HZMST(HZM)
 ....I $$^W4MSL(LAK),$$SUGL^W4L(LAK)=P1KVLAK S OK=1 Q
 ...N N S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","ASR",N)) Q:N=""  D  Q:OK
 ....S LAK=$P(^(N),"*") I $$^W4MSL(LAK),$$SUGL^W4L(LAK)=P1KVLAK S OK=1 Q
 ..;
 ..F I=1:1 Q:'$D(@$$^W4ORD@(HZM,I))  I $$HRP^W4HZMST(HZM,I)["rvan"&(SET=5)!(SET'=5) D
 ...D PARVRM(^(I)) D
 ....S I1=I N I S PARIT=PAR
 ....S I="" F  S I=$O(@$$^W4ORD@(HZM,I1,I)) Q:I=""  D PARTSF(I,^(I))
 ;
 I $G(DOCH)="Y"!($G(DOCH)="Z") D
 .N LAST,DT2 S DT2=$$^%L1DC(DAT2,3)
 .N LAST S LAST=$O(@$$^W4GL("P1H")@(DT2,99999999),-1)
 .I LAST S ^(LAST)=$G(@$$^W4GL("P1H")@(DT2,LAST))_",P"
 Q
 ;
 ;
CLZ ;
 I '$$SGYOM Q
 ;
 I $D(DOCH),$G(@$$^W4GL("P1H")@(TRH,HZM))["^" D  Q
 .I ^(HZM)[",P"!$O(@$$^W4GL("P1H")@(TRH,HZM)) K @$$^W4MAIN("VRM")
 ;
 I $G(DOCH)="Y"!($G(DOCH)="X"),$G(@$$^W4GL("P1H")@(TRH,HZM))["?" D
 .I ^(HZM)[",P"!$O(@$$^W4GL("P1H")@(TRH,HZM)) K @$$^W4MAIN("VRM")
 Q
 ;
 ;
CLPLU ;
 N DT1,DT2
 S DT1=$$^%L1DC(DAT01,4)
 S DT2=$$^%L1DC(DAT02,4)
 ;;Q:DT2-DT1>31
 D ^W4CLPLU(DT1,DT2)
 Q
 ;
PLUHZ ;
 N DT1,DT2
 S DT1=$$^%L1DC(DAT01,4)
 S DT2=$$^%L1DC(DAT02,4)
 ;;Q:DT2-DT1>31
 D ^W4CLPLU(DT1,DT2)
 Q
 ;
 ;
ALL(GLB) ;  ^PLUTOT(DAT,MRK,PAR) -- ^VRM(JB,PRT)
 N DT1,DT2
 S DT1=$$^%L1DC(DAT01,4)
 S DT2=$$^%L1DC(DAT02,4)
 ;
 F DT=DT1:1:DT2 D
 .N PAR,COL1,SUM1,COL,SUM,ST,SHN,HN1,DAT,A S DAT=$ZD(DT,"YYMMDD")
 .D PUT^%W1PRM("COMPDAT",$ZD(DT,"DD.MM.YY"))
 .S PAR="" F  S PAR=$O(@GLB@(DAT,MRK,PAR)) Q:PAR=""  S A=$G(^(PAR)) I $P(PAR,"-")'="" D
 ..S PAR=$$EZD(PAR)
 ..I PAR<$G(MEPAR) Q
 ..I $G(ADPAR),PAR>$G(ADPAR) Q
 ..I $G(NS),PAR,'$D(@$$^W4GL("P1SET")@(NS,$P(PAR,"-"))) Q
 ..I $G(SUGP),$$SUG^W4P($P(PAR,"-"))'=SUGP Q
 ..S COL1=$P(A,"*"),SUM1=$P(A,"*",2),HN1=$P(A,"*",4)
 ..S MH1=$$MH^W4P($P(PAR,"-"))
 ..S PRT=PAR
 ..S ST=$G(@$$^W4MAIN("VRM")@(PRT))
 ..S COL=$P(ST,"*"),SUM=$P(ST,"*",2),SHN=$P(ST,"*",3)
 ..N SCOL S SCOL=COL+COL1
 ..I SCOL["." S SCOL=$J(SCOL,3,3)
 ..S @$$^W4MAIN("VRM")@(PRT)=SCOL_"*"_(SUM+SUM1)
 ..S $P(@$$^W4MAIN("VRM")@(PRT),"*",3)=SHN+HN1
 .Q
 Q
 ;
PARVRM(STHZ) ;
 N PRT,COL,COL1,ST,SUM,SUM1
 S PAR=$P(STHZ,"\",1)
 S PAR=$$EZD(PAR)
 S PRT=PAR Q:PRT=""
 ;
 I PAR?1N.N D
 .S PRT=PAR
 .S PRT=PRT_$S($P(STHZ,"\",2)'="":"-"_$P(STHZ,"\",2),1:"-00")
 ;
 S COL1=$P(STHZ,"\",5)
 S SUM1=$P(STHZ,"\",7)-$P(STHZ,"\",6)
 S ST=$G(@$$^W4MAIN("VRM")@(PRT))
 S COL=$P(ST,"*"),SUM=$P(ST,"*",2)
 N SCOL S SCOL=COL+COL1
 I SCOL["." S SCOL=$J(SCOL,3,3)
 S @$$^W4MAIN("VRM")@(PRT)=SCOL_"*"_(SUM+SUM1)
 S COLP=COL1
 Q
 ;
 ;
PARTSF(PAR,STTSF) ;
 N PRT,COL,COL1,ST,SUM,SUM1,MHT
 S PAR=$$EZD(PAR)
 S PRT=PAR
 ;
 D
 .I '$P(STTSF,"\",3) S COL1=COLP Q
 .S COL1=+$P(STTSF,"\",3)
 ;
 S MHT=$P(STTSF,"\",2)
 S SUM1=COL1*MHT ;;*4
PTSF Q:$G(PRT)=""
 S ST=$G(@$$^W4MAIN("VRM")@(PRT))
 S COL=$P(ST,"*"),SUM=$P(ST,"*",2)
 N SCOL S SCOL=COL+COL1
 I SCOL["." S SCOL=$J(SCOL,3,3)
 S @$$^W4MAIN("VRM")@(PRT)=SCOL_"*"_(SUM+SUM1)
 Q
 ;
 ;
 ;
PRT1 S @%PRT1="" I $L($G(@%PRT)) S @%PRT1=$$SHEM^W4P(%PRT)
 Q
EREND S %SC("ER")=1 Q
 ;
CHKPRM(STAM) ;
 D PUT^%W3DEB("W4DP1-CHKPRM","MEPAR=ADPAR & DAT1=DAT1 & DAT2=DAT2")
 I '$$DATVLD(DAT1) Q "0;DATENOTVALID;;DAT1ID"_$$DATVLD(DAT1)
 I '$$DATVLD(DAT2) Q "0;DATENOTVALID;;DAT2ID"_$$DATVLD(DAT2)
 I $$^%L1DC(DAT2,3)<$$^%L1DC(DAT1,3) Q "0;RANGENOTVALID;;DAT1IDdd"
 I MEPAR>ADPAR Q "0;RANGENOTVALID;;MEPAR"
 Q 1
 ;
SCRN(STAM) ;
 Q "W4DP1"
 ;
DATVLD(DAT) ;
 Q $$DATVLD^W4REPSCR(DAT)
 ;
 ;
SGYOM(STAM) ; 
 I $D(SGIRATJOM) Q 1
 Q 0
 ;
EZD(PAR) ; 
 I $G(PAR)="" Q ""
 I $P(PAR,"-")="" Q ""
 I $G(@$$^W4GL("W4EZD")@(PAR)) Q ^(PAR) 
 I $G(@$$^W4GL("W4EZD")@($P(PAR,"-"))) Q ^($P(PAR,"-")) 
 Q PAR 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

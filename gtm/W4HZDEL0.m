W4HZDEL(HZM,W4HZDEL) ; [ 04.07.12 06:16 ] [ 02.07.12 12:44 ] [ 14.11.11 15:11 ]
 ; IN - HZM,MN
 ;------------------------------------------
BG N (JB,%REM,%ARG,HZM,W4HZDEL,MN)
 ;
 D OVRZIC
 ;
 S RS="OK"
 ;
 S MLZ=$$MKBL^W4HZMST(HZM)
 I 'MLZ S MLZ=$G(@$$^W4GL("P1MLZ")@(HZM))
 ;
 N TMPHZ S TMPHZ=$$^W4MAIN("TMPHZ")
 K @TMPHZ
 M @TMPHZ=@$$^W4ORD@(HZM)
 I '$$TSTMRG^W4HZMST(HZM) K @TMPHZ@("BIT")
 K @TMPHZ@("CBOLD")
 ;
 N SIBA,SIBA1,SUG
 S SIBA=$$GET^W4TMPANS("DEL","CAUSEDEL")
 S SIBA1=""
 S:SIBA["::" SIBA1=$P(SIBA,"::",2),SIBA=$P(SIBA,"::")
 S SUG=$$GET^W4TMPANS("DEL","EXIT2KITCHEN?")
 S SUG=$P(SUG,"::")
 ;
 S RS="OK:"_HZM,RES=""
 N I,I1,I2 F I=1:1 Q:'$D(@TMPHZ@(I))
 ;
 I $$TSTMRG^W4HZMST(HZM) D  G HR
 .N ITRAST,I2,KF,QN,MH S KF=1
 .F I1=1:1:I-1 D
 ..S ITRAST=$$ITRAST^W4HZMST(HZM,I1)
 ..Q:ITRAST'>0
 ..S PRT=$P($G(@TMPHZ@(I1)),"\",1)
 ..S QN=$P($G(@TMPHZ@(I1)),"\",5) Q:'QN
 ..S MH=$P($G(@TMPHZ@(I1)),"\",4)
 ..S I2=$O(@TMPHZ@(99999),-1)+1
 ..M @TMPHZ@(I2)=@TMPHZ@(I1)
 ..S @TMPHZ@("MRG",I1)=ITRAST+$G(@TMPHZ@("MRG",I1))
 ..S @TMPHZ@(I2)=$P($G(@TMPHZ@(I2)),"\@@")
 ..S @TMPHZ@("BIT",I2)=$S($G(MN):MN_"*"_MLZ,1:MLZ_"*"_MLZ)_"*"_SIBA_"*"_SIBA1_"*"_$H_"*"_SUG_"*"_$$^W4MYDVN
 ..I 'SUG D SET^W4ITEND(PRT,-ITRAST)
 ..S $P(@TMPHZ@(I2),"\",5)=-ITRAST
 ..S $P(@TMPHZ@(I2),"\",8)=SIBA1
 ..N SUMT S SUMT=0
 ..I $D(@TMPHZ@(I2))>9 D
 ...N N S N="" F  S N=$O(@TMPHZ@(I2,N)) Q:N=""  D
 ....N QNTO S QNTO=$P($G(^(N)),"\",3)
 ....N ITRAT
 ....S ITRAT=$$ITRAT(HZM,I1_"-"_N,QNTO,ITRAST,QN)
 ....S $P(@TMPHZ@(I2,N),"\",3)=-ITRAT
 ....S @TMPHZ@("MRG",I1_"-"_N)=$G(@TMPHZ@("MRG",I1_"-"_N))+ITRAT
 ....N A1 S A1=$G(^(N))
 ....N MHT S MHT=$P(A1,"\",2)
 ....I $D(@TMPHZ@(I2,N))<10 D
 .....S SUMT=SUMT-(MHT*ITRAT)
 .....I 'SUG D SET^W4ITEND(N,-ITRAT)
 ....I $D(@TMPHZ@(I2,N))>9 D
 .....N NN S NN="" F  S NN=$O(@TMPHZ@(I2,N,NN)) Q:NN=""  D
 ......N A2,PRTT,TSFT,MH3 S A2=$G(^(NN))
 ......S PRTT=$P(A2,"\"),TSFT=$P(A2,"\",4),MH3=$P(A2,"\",7)
 ......I PRTT S QNO3=$P(A2,"\",3)
 ......E  S QNO3=$P(A2,"\",5)
 ......N QN3 S QN3=$$ITRAT(HZM,I1_"-"_N_"-"_NN,QNO3,ITRAST,QN)
 ......I PRTT S $P(^(NN),"\",3)=-QN3 I 'SUG D SET^W4ITEND(PRTT,-QN3)
 ......I TSFT S $P(^(NN),"\",5)=-QN3 ;I 'SUG D SET^W4ITEND(TSFT,-QN3)
 ......S SUMT=SUMT-(QN3*MH3)
 ......S @TMPHZ@("MRG",I1_"-"_N_"-"_NN)=$G(@TMPHZ@("MRG",I1_"-"_N_"-"_NN))+QN3
 ..
 ..S $P(@TMPHZ@(I2),"\",6)=SUMT
 ..S $P(@TMPHZ@(I2),"\",7)=-ITRAST*MH+SUMT
 ;
 N I2
 F I1=1:1:I-1 D
 .S I2=I1+I-1
 .M @TMPHZ@(I2)=@TMPHZ@(I1)
 .S @TMPHZ@(I2)=$P($G(@TMPHZ@(I2)),"\@@")
 ;
 N OLDI ;
 F I2=I:1 Q:'$D(@TMPHZ@(I2))  D  I $P(@TMPHZ@(I2),"\",5)<0 S @TMPHZ@("BIT",I2)=$S($G(MN):MN_"*"_MLZ,1:MLZ_"*"_MLZ)_"*"_SIBA_"*"_SIBA1_"*"_$H_"*"_SUG_"*"_$$^W4MYDVN
 .S OLDI=I2-I+1
 .S ST=$G(^(I2))
 .S $P(ST,"\",2)=SUG ; - YAZA OR LO
 .S $P(ST,"\",9)=""
 .I 'SUG D SET^W4ITEND($P(ST,"\"),-$P(ST,"\",5))
 .S @TMPHZ@("MRG",OLDI)=$G(@TMPHZ@("MRG",OLDI))+$P(ST,"\",5)
 .S $P(ST,"\",5)=-$P(ST,"\",5)
 .S $P(ST,"\",7)=-$P(ST,"\",7)
 .S $P(ST,"\",6)=-$P(ST,"\",6)
 .S $P(ST,"\",8)=SIBA1
 .S @TMPHZ@(I2)=ST
 .I $P(ST,"\")>0,$D(@TMPHZ@(I2))>9 D
 ..N N S N="" F  S N=$O(@TMPHZ@(I2,N)) Q:N=""  D
 ...S ^(N)=$P(^(N),"\@@")
 ...N QNT S QNT=-$P(^(N),"\",3)
 ...S $P(^(N),"\",3)=QNT
 ...S @TMPHZ@("MRG",OLDI_"-"_N)=$G(@TMPHZ@("MRG",OLDI_"-"_N))-QNT
 ...I $D(@TMPHZ@(I2,N))<10,'$G(SUG) D
 ....D SET^W4ITEND(N,QNT)
 ...I $D(@TMPHZ@(I2,N))>9 D
 ....N NN S NN="" F  S NN=$O(@TMPHZ@(I2,N,NN)) Q:NN=""  D
 .....S ^(NN)=$P($G(^(NN)),"\@@")
 .....N A2 S A2=^(NN)
 .....N PRTT,TSFT S PRTT=$P(A2,"\"),TSFT=$P(A2,"\",4)
 .....I PRTT D
 ......N QN3 S QN3=$P(A2,"\",3)
 ......S $P(^(NN),"\",3)=-QN3
 ......I '$G(SUG) D SET^W4ITEND(PRTT,-QN3)
 ......S @TMPHZ@("MRG",OLDI_"-"_N_"-"_NN)=$G(@TMPHZ@("MRG",OLDI_"-"_N_"-"_NN))+QN3
 .....I TSFT D
 ......N QN3 S QN3=$P(A2,"\",5)
 ......S $P(^(NN),"\",5)=-QN3
 ......I '$G(SUG) D SET^W4ITEND(TSFT,-QN3)
 ......S @TMPHZ@("MRG",OLDI_"-"_N_"-"_NN)=$G(@TMPHZ@("MRG",OLDI_"-"_N_"-"_NN))+QN3
 ;
HR I $$^%W1LNG="H" D
 .S HRA2="dpnfd lehia"
 .I $G(SIBA1)["fkxnl dxard" S HRA2=SIBA1
 .S $P(@TMPHZ@("HR2"),"\\")=HRA2
 ;
 K @$$^W4ORD@(HZM)
 M @$$^W4ORD@(HZM)=@TMPHZ K @TMPHZ
 ;
 I $G(NMB) K @$$^W4GL("P1EZB")@(NMB) D  ;--- BITUL IHUD SHULHANOT BAR
 .N N S N="" F  S N=$O(@$$^W4IORD("P1EZBI")@(N)) Q:N=""  I $G(^(N))=NMB K ^(N)
 ;
 I $D(@$$^W4ORD@(HZM,"CB")) S RS=$$DELCB(HZM)
 ;
 D PUT^W4HZMST(HZM,"HNH,DMSH,MAM,SHUL,SHULA,HNHAH,DMSAH,HNH2,SOAD",0)
 D ^W4CALC(HZM)
 N TSHL,HNH
 S TSHL=$$TSHL^W4HZMST(HZM)
 ;
 I TSHL D
 .S HNH=TSHL,TSHL=0
 .D PUT^W4HZMST(HZM,"HNH",HNH)
 .D PUT^W4HZMST(HZM,"TSHL",TSHL)
 ;
 S @$$^W4GL("P1DEL")@(HZM)=HZM
 D ^%S2GLSV($$^W4GL("P1DEL")_"("_HZM_")",$$^W4FGIB)
 S @$$^W4GL("P1DELI")@(HZM)=HZM
 D ^%S2GLSV($$^W4GL("P1DELI")_"("_HZM_")",$$^W4FGIB)
 ;
 I '$$ITRA^W4HZMST(HZM) D
 .D SETCLOSE^W4HZMST(HZM)
 .S @$$^W4ORD@(HZM,"CB")=""
 ;
 D ^W4GIBHZ(HZM)
 Q RS
 ;
 ;
DELCB(HZM) ;
 N (JB,%ARG,%REM,HZM,%BS)
 N N,N1,DAT,KUP D ^W4IN
 D OVRZIC S RS="OK",RES=0
 ;
 S SHULO=$$SHUL^W4HZMST(HZM)
 S MZMOO=$$MZM^W4HZMST(HZM)
 S CHKOO=$$CHK^W4HZMST(HZM)
 S SHULAO=$$SHULA^W4HZMST(HZM)
 ;
 K @$$^W4ORD@(HZM,"CBOLD")
 ;
 S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB",N)) Q:N=""  D
 .I N="MZ"!(N="HNH1") D
 ..N MAXN1 S MAXN1=$$LAST(HZM,N)
 ..N N1 S N1="" F  S N1=$O(@$$^W4ORD@(HZM,"CB",N,N1)) Q:N1=""  Q:N1>MAXN1  D
 ...N A S A=$G(^(N1))
 ...N NEWIND S NEWIND=$$NEW(HZM,N)
 ...I N="HNH1",$P(A,"*",5)="VALUECARD BONUS" Q
 ...D BITTS^W4HZBIT(HZM,N,NEWIND,N1)
 .
 .I N="CH" D
 ..S DAT=$ZD(P1DZ,"YYMMDD")
 ..N MAXN1 S MAXN1=$$LAST(HZM,N)
 ..S N1="" F  S N1=$O(@$$^W4ORD@(HZM,"CB",N,N1)) Q:N1=""  Q:N1>MAXN1  D
 ...N NEWIND S NEWIND=$$NEW(HZM,N)
 ...S ^(NEWIND)=$G(@$$^W4ORD@(HZM,"CB",N,N1))
 ...S $P(^(NEWIND),"*")=-$P(^(N1),"*")
 ...D ^W4GTVCH(^(N1),"CH")
 ...S KUP=901 D ^W4CH
 .;
 .I N="M" D  ; -- MATBEA
 ..N MAXN1 S MAXN1=$$LAST(HZM,N)
 ..N N1 S N1="" F  S N1=$O(@$$^W4ORD@(HZM,"CB",N,N1)) Q:N1=""  Q:N1>MAXN1  D
 ...N NEWIND S NEWIND=$$NEW(HZM,N)
 ...S ^(NEWIND)=$G(@$$^W4ORD@(HZM,"CB",N,N1))
 ...S $P(^($$NEW(HZM,N)),"!")=-$P(^(N1),"!")
 .;
 .
 .I N="V" D  I %BS Q
 ..N GWUL,GWMIN,CA
 ..S GWUL=$G(@$$^W4PL@("GWULZ"),300),GWMIN=100
 ..S:GWUL<GWMIN GWUL=GWMIN
 ..S N1="",%BS=0
 ..N MAXN1 S MAXN1=$$LAST(HZM,N)
 ..F  S N1=$O(@$$^W4ORD@(HZM,"CB",N,N1)) Q:N1=""  Q:N1>MAXN1  D  I %BS D BACK(CA) S %BS=0
 ...  N A S A=$G(^(N1))
 ...  S CA=$P(A,"*",7)
V1 ...I CA'>GWUL D V(HZM,N1,CA) Q:%BS'=OVRZIC  S GWUL=GWUL\2 Q:GWUL<GWMIN  S %BS=0 G V1
 ...
 ...I CA>GWUL D
 ....N SVZ,IVZ S SVZ=0
 ....F IVZ=1:1 Q:SVZ+GWUL>CA  D V(HZM,N1,GWUL) D:'%BS!(%BS=OVRZIC)  Q:%BS
 .....S:'%BS SVZ=SVZ+GWUL
 .....I %BS=OVRZIC&(GWUL>GWMIN) S GWUL=GWUL\2,%BS=0
 ....I CA-SVZ>0 D V(HZM,N1,CA-SVZ)
 ;
 ;;I '$G(%BS) D
 .S GLBV=$$^W4ORD_"("_HZM_")"
 .N P1HZTM,P1HZHB2,P1HZHB,P1HZHB1,IET,ITS,SHM
 .S IET="ETHB",ITS=2,SHM="NCAB",P1HZHB="",SHET=1
 .D ^W4MDPPC
 .D P1^W4HZTM
 ;
 I $D(@$$^W4ORD@(HZM,"CB","ASR")) D
 .N SHULA
 .S N="",SHULA=0,$P(@$$^W4ORD@(HZM),"\",17)=0
 .I $G(@$$^W4ORD@(HZM,"S"))>3 D
 ..S @$$^W4ORD@(HZM,"S")=2
 .D
 ..N MAXN1 S MAXN1=$$LAST(HZM,"ASR")
 ..S N1="" F  S N1=$O(@$$^W4ORD@(HZM,"CB","ASR",N1)) Q:N1=""  Q:N1>MAXN1  D  Q:RES
 ...D ^W4GTVCH(^(N1),"ASR")
 ...S ASR=-ASR,LKHNH=-LKHNH,KMTL=-KMTL
 ...
 ...I LKHN=$$^W4CIBLKH,'$D(@$$^W4ORD@(HZM,"CIB")) D  Q:RES
 ....N %S,%TO
 ....D  Q:RES
 .....S RES=$$^WCCANC(HZMLK,CIBUID)
 .....H:$O(@$$^W4ORD@(HZM,"CB",N,N1))'="" 2
 ...
 ...I $$IFVC^WV(HZM,N1) D  Q:RES'="OK"
 ....N %S,%TO
 ....S RES=$$^WVCANC(HZM,"",N1,HZMLK)
 ....H:$O(@$$^W4ORD@(HZM,"CB","ASR",N1))'="" 2
 ...
 ...I LKHN=$$^W4TBLKH D  Q:RES
 ....N %S,%TO S RES=-1
 ....D:TBCARD&ASR  Q:RES
 .....S RES=$$^WTBCANC(HZM,TBCARD,-ASR-LKHNH) Q:RES
 .....S LKHNH=$G(TBVL("DISCORD"))
 .....S HZMLK=$G(TBVL("TRID"))
 .....S TBCARD=$G(TBVL("CARD"))
 .....S TBRECID=$G(TBVL("RECID"))
 ...
 ...S KUP=901,CUSN=LKHN,HRA="",FLP=""
 ...N N,N1,PRBIT S PRBIT="" D ^W4ASR
 ..
 ;
 ;
 I $$ISDISC^WV(HZM) D
 .S RES=$$^WVCBONUS(HZM)
 ;
 N MZM,CH,CA,ASR,TL
 S MZM=$$SMZ^W4HZMST(HZM)-$$ODEF^W4HZMST(HZM)
 S CH=$$SCH^W4HZMST(HZM)
 S CA=$$SCA^W4HZMST(HZM)
 S ASR=$$SAS^W4HZMST(HZM)
 S TL=$$TL^W4HZMST(HZM) ; --------- STL - ??????????
 ;
 D PUT^W4HZMST(HZM,"MZM",MZM)
 D PUT^W4HZMST(HZM,"CH",CH)
 D PUT^W4HZMST(HZM,"CA",CA)
 D PUT^W4HZMST(HZM,"ASR,SHULA",ASR)
 ;
 N SUM S SUM=MZM+CH+CA+ASR+TL
 D PUT^W4HZMST(HZM,"SHUL",SUM)
 ;
 D PUT^W4HZMST(HZM,"TSHL,HNH,HNHAH,DMSH,DMSAH,SOAD",0)
 ;
 S MZM=$$MZM^W4HZMST(HZM)
 S CHK=$$CHK^W4HZMST(HZM)
 S SHUL=$$SHUL^W4HZMST(HZM)
 S SHULA=$$SHULA^W4HZMST(HZM)
 ;
 D PETEK^W4T1
 ;
 I RES,RS["OK" S $P(RS,":",3)=RES
 Q RS
 ;
 ;
V(HZM,N1,CA) ;
 N RS S RS=$$BITV^W4PAYCA(HZM,HZM,N1,CA)
 I RS'="OK;000" S %BS=+$P(RS,";",2)
 Q
 ;
NEW(HZM,IND) ;
 Q $$LAST(HZM,IND)+1
 ;
LAST(HZM,IND) ;
 Q $O(@$$^W4ORD@(HZM,"CB",IND,9999),-1)
 ;
BACK(CA) ;
 S $P(@$$^W4ORD@(HZM,"CB"),"\",4)=$P($G(@$$^W4ORD@(HZM,"CB")),"\",4)+CA
 S $P(@$$^W4ORD@(HZM),"\",12)=$P($G(@$$^W4ORD@(HZM)),"\",12)+CA
 Q
 ;
ITRAT(HZM,NOMCD,QN,IT0,QN0) ;
 I $D(@$$^W4ORD@(HZM,"MRG",NOMCD)) Q $$ITRAST^W4HZMST(HZM,NOMCD)
 I '$G(QN0) Q QN
 I $G(QN)'["*" Q QN
 Q IT0*$P(QN,"*",2)
 ;
TV(STAM) ;
 N HZM S HZM=$$GET^%W1PRM("HZM")
 G BG
 ;
OVRZIC ;
 S OVRZIC=$G(@$$^W4PL@("OVRZIC"),129)
 Q

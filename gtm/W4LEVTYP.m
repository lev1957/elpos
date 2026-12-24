W4LEVTYP ; TYPE OF REPORT  [ 03.12.26 08:33 ] [ 03.11.26 15:53 ] [ 04.10.26 14:23 ] 
BG K (JB,%ARG,%REM,GLFILE)
 ;  - INPUT : %ARG("MESTRING"),%ARG("ADSTRING")
 ;            %ARG("MESUG"),%ARG("ADSUG")
 ;
 Q:$G(%ARG("SHOW"))=0
 I $G(@$$^W4PRM@("LEVOLD")) D ^W4LEVTPO Q
 ;
 S JOM="`abcdey" S:'$D(@$$^W4CLKPRM@("USER")) @$$^W4CLKPRM@("USER")=""
 I '$D(GLFILE) S GLFILE=$$^W4GL("FILE")
 D ^%L1TS
 ;
 D ^W4MDPPC
 K @$$^W4MAIN("TMPS111")
 ;
1 K FIRST S FRST=1
 S STRING1=$G(%ARG("MESTRING"))
 S STRING2=$G(%ARG("ADSTRING"))
 I 'STRING2 S STRING2=90000
 ;
 I $G(%ARG("MONTH")) D
 .S DAT11=$G(%ARG("DAT"))
 .S %ARG("MEDAT")="01"_$TR($E(DAT11,3,10),"/","")
 .S %ARG("ADDAT")=$$LMM^%L1DC(DAT11)_$TR($E(DAT11,3,10),"/","")
 ;
 S DAT11=%ARG("MEDAT")
 S DAT21=%ARG("ADDAT")
 ;
 I $G(%ARG("MONTH")) D
 .S DAT11="01"_$TR($E(DAT11,3,10),"/","")
 .S %ARG("MEDAT")=DAT11
 .S DAT21=$$LMM^%L1DC(DAT11)_$TR($E(DAT11,3,10),"/","")
 .S %ARG("ADDAT")=DAT21
 ;
 S DAT1=$$^%L1DC(DAT11,2)
 S DAT2=$$^%L1DC(DAT21,2)
 S MESUG=$G(%ARG("MESUG"))
 S ADSUG=$G(%ARG("ADSUG"))
 I 'ADSUG S ADSUG=9999
 S MESUGMS=$G(%ARG("MESUGMS"))
 S ADSUGMS=$G(%ARG("ADSUGMS"))
 S FLSR=$G(%ARG("FLSR"))
 S KVUZA=0
 I $G(%ARG("KVUZA"))!($G(%ARG("KVUZA"))="on") S KVUZA=1
 S FLSLR=0
 I $G(%ARG("FLSLR"))!($G(%ARG("FLSLR"))="on") S FLSLR=1
 S DAF=1 ;;$G(%ARG("DAF"))
 ;
 S %CPOZ=5
 ;
 K @$$^W4MAIN("VRM")
 ;
 W "<div align=""center"" >",!
 W " <div id=""excel""></div>",!
 I $G(%ARG("FROMRPR")) D
 .D ^W4BCK
 ;
 S STRING="",PG=0,SH1=0
 ;
 I 'KVUZA F  S STRING=$O(@GLFILE@(STRING)) Q:STRING=""  I STRING'<STRING1,STRING'>STRING2 D
 .I ADSUGMS,$$SUGMS(STRING)<MESUGMS!($$SUGMS(STRING)>ADSUGMS) Q
 .S KVZ=$$SUG(STRING)
 .I KVZ'<MESUG,KVZ'>ADSUG D
 ..S DAF=$S('PG:1,1:0) I $G(%ARG("FLDAF")) S DAF=1
 ..D PCO
 ..S ^AA("W4LEVTYP",STRING)=$G(%ARG("FLDAF"))_"\"_SH_"\"_SH1
 ..I $G(%ARG("FLDAF")) D:SH!SH1 PGBREAK(1) S SH=0,SH1=0
 ;
 I KVUZA D  ; -- MIUN LEFI KVUZOT
 .N N S N="" F  S N=$O(@GLFILE@(N)) Q:N=""  S @$$^W4MAIN("VRM")@(+$$SUG(N),N)=""
 .S KVZ="" F  S KVZ=$O(@$$^W4MAIN("VRM")@(KVZ)) Q:KVZ=""  D
 ..S STRING="" F  S STRING=$O(@$$^W4MAIN("VRM")@(KVZ,STRING)) Q:STRING=""  D
 ...I KVZ'<MESUG,KVZ'>ADSUG,STRING'<STRING1,STRING'>STRING2 D
 ....I ADSUGMS,$$SUGMS(STRING)<MESUGMS!($$SUGMS(STRING)>ADSUGMS) Q
 ....S DAF=0 I $G(%ARG("FLDAF")) S DAF=1
 ....D PCO
 ....I $G(%ARG("FLDAF")),SH>1,SH1>1 S SH=0 D PGBREAK(1)
 ;
 K @$$^W4MAIN("VRM")
 ;
 W "</div>",!
 Q
 ;
 ;
SUGMS(STRING) Q $$SUGMS^W4LEVSUG(STRING)
SUG(STRING) Q $$SUG^W4LEVSUG(STRING)
 ;
 ;------------------------- BODY --------------------------
PCO ;
 I $G(@$$^W4PRM@("LEVOLD")) D PCO^W4LEVTPO Q
 ;
 K SUMGV S H1=0
 S SH=0,RSIZE=50
 S FLDATA=0
 S M125=0
 ;
 Q:$G(STRING)=""
 ;
 S MAS(1)=STRING,MAS(2)=$$^W4NAME(STRING) ;-- NAME
 S MAS(2,"M")=$$^W4NAME(STRING)
 S MAS(3)=DAT11,MAS(4)=DAT21 ;-- ME - AD
 S MAS(5)=$$SUGMS1^W4LEVPR(STRING) ;-- NAME
 ;
 S FIRST=1 G BODY
 ;
TV(STRING,DAT1,DAT2) ;----- T.VX. FOR COMPUTING ONLY ( IF COMPUT '="" )
 ;-- OUTPUT : COLJ("AV"),- "MHL"), - "HF") , - "ML"), - "HT"), - "SHON")
 ;            SUM - KAMUT SHNIJOT AVODA
 ;-------------------------------------------------------------
 ;
 I $G(@$$^W4PRM@("LEVOLD")) D TV^W4LEVTPO(STRING,DAT1,DAT2) Q
 ;
BODY K M,H1,M1,COLG,COLJ,PSUM,PTSH,MSCR
 N D,D1,D2,I,N,N1,NN,TT,VN1,MHTM,SUMGV
 ;
 S JOMVAV=6
 I '$D(GLFILE) S GLFILE=$$^W4GL("FILE")
 ;
 S SUGMS=$$SUGMS(STRING)
 I SUGMS=1 S SUGMS=2
 S SUG=$$SUG(STRING)
 ;
 S TVAV=$$GET1^W4LEVKVZ(SUG,"TVAV")
 K MGV0,MGVV
 ;
 I SUGMS=2 D  ;-- BASIS + NOSAFOT
 .N I
 .F I=1:1:3 S MGV0(I)=$$GET1^W4LEVKVZ(SUG,"SHAA"_(I-1))
 .F I=1:1:3 S MGVV(I)=$$GET1^W4LEVKVZ(SUG,"SHAAV"_(I-1)) ;-- YOM 6
 .I '$G(MGV0(1))!'$G(MGV0(2)) D
 ..D WRONGHR
 ;
 I SUGMS=3 D  ;-- MISHMEROT
 .N I
 .F I=1:1:3 S MGV0(I)=$$GET1^W4LEVKVZ(SUG,"SHAAME"_I)
 .F I=1:1:3 S MGVV(I)=$$GET1^W4LEVKVZ(SUG,"SHAAMV"_I) ; -- YOM 6
 .I '$G(MGV0(1))!'$G(MGV0(2)) D
 ..D WRONGHR
 ;
 S SUM=0
 S D1=$$^%L1DC(DAT1,4),D2=$$^%L1DC(DAT2,4)
 ;
 ;---> COLJ("AV")
 S JAMIM=$$GET1^W4LEVKVZ(SUG,"JAMIM")
 ;
 I 'JAMIM,$E(DAT1,1,4)=$E(DAT2,1,4),$E(DAT1,5,6)="01",$E(DAT2,5,6)>27 D
 .S JAMIM=D2-D1+1
 .F D=D1:1:D2 I $$^%L1DC(D,9)="y" S JAMIM=JAMIM-1
 ;
 I $G(@$$^W4CLKPRM@("SHNIC")),SUGMS=4 D
 .S COLJ("AV")=D2-D1+1
 .F D=D1:1:D2 I $$^%L1DC(D,9)="y" S COLJ("AV")=COLJ("AV")-1
 ;
 K SHBT S SHBT=0,VAV=0,SUMD=0,ENDC=0 K MMM
 ;
 F D=D1:1:D2+1 D:$D(M) PC K M Q:ENDC  S N=$$^%L1DC(D,2) I $D(@GLFILE@(STRING,N)) D
 .I $G(@$$^W4CLKPRM@("NONIGHT")) K H1 ;--- EIN MISHMERET LAILA
 .K HR S N1=""
 .N OKF S OKF=0
 .
 .I '$G(@$$^W4CLKPRM@("SHNIC"))!(SUGMS'=4) D
 ..F  S N1=$O(@GLFILE@(STRING,N,N1)) Q:N1=""  D  Q:OKF
 ...I $G(^(N1))="I",D'>D2 S COLJ("AV")=$G(COLJ("AV"))+1,OKF=1 ; - K-VO DNEY
 .
 .K %DN,%DS S (M1,M(5))=$$^%L1DC(N,1) ;-- N - YYMMDD
 .
 .S N1="",OLDI=-1
 .F  S N1=$O(@GLFILE@(STRING,N,N1)) Q:N1=""  Q:ENDC  S LASTDAY=N,LASTTIME=N1 D  S N1=LASTTIME
 ..Q:D=(D2+1)&'N1
 ..S VN1=$G(@GLFILE@(STRING,N,N1)),N11=$O(^(N1))
 ..I $D(@GLFILE@(STRING,N,N1,"H"))#2 S HR=^("H")
 ..
 ..I $D(@GLFILE@(STRING,N,N1,"HZM")),$G(COMPUT)="BLRD" D
 ...S SUM=0,H1=N1 K SUMGV
 ..
 ..S:'$D(JOM) JOM="`abcdey"
 ..
 ..S JJOM=$$^%L1DC($$^%L1DC(N,1),8)
 ..
 ..S M(4)=$E(JOM,JJOM)
 ..N I,TSHB1,TSHB2,TSHB3
 ..F I=1:1:3 S @("TSHB"_I)=$$TH($$GET1^W4LEVKVZ(SUG,"SHB"_I)) ; -- GWULOT SHABAT IN SECONDS
 ..I TSHB3 S TSHB2=0
 ..
 ..N DAYH1,DAYH2,DAYH3,HAG,HAG1,HAG2,HAG3 S (HAG,HAG1,HAG2,HAG3)=""
 ..S DAYH1=$$^%L1DC(N,4)-1
 ..S DAYH2=$$^%L1DC(N,4)
 ..S DAYH3=$$^%L1DC(N,4)+1
 ..S HAG1=$G(@$$^W4GL("LEVHAG")@(DAYH1))
 ..S HAG2=$G(@$$^W4GL("LEVHAG")@(DAYH2))
 ..S HAG3=$G(@$$^W4GL("LEVHAG")@(DAYH3))
 ..
 ..I 'HAG1,'HAG2,'HAG3,JJOM<6,JJOM>1 K SHBT S SHBT=0
 ..I 'HAG2,'HAG3,'TSHB2,JJOM=1,VN1="I" K SHBT S SHBT=0
 ..
 ..I JJOM<7 D TSHBHAG
 ..
 ..I D=(D2+1),VN1="I" S ENDC=1 Q
 ..
 ..I VN1="I",$G(MESHAA)!$G(ADSHAA),$D(P1TIPDAY) D  I $$TH(MESHAA)>N1!($$TH(ADSHAA)<N1) Q
 ...S:ADSHAA<5 ADSHAA=ADSHAA+24
 ..
 ..I VN1="I" D
 ...I JJOM=JOMVAV,'HAG2 S VAV=1
 ...I JJOM'=JOMVAV S VAV=0
 ...
 ...;  -----------------------------   N1 - CURRENT TIME IN SECONDS
 ...I TSHB1!TSHB2!TSHB3 D
 ....I JJOM=6!HAG3,JJOM'=7,'HAG2,TSHB1 D  Q
 .....S:N1'<TSHB1 VAV=0
 .....S SHBT=6 I HAG3!HAG2 S SHBT("HAG")=""
 ....I JJOM=7!HAG2,TSHB3,N1<TSHB3 S SHBT=7 I HAG2 S SHBT("HAG")="" Q
 ....I JJOM=7!HAG2,'TSHB3,'TSHB2 S SHBT=7 I HAG2 S SHBT("HAG")="" Q
 ....
 ....I JJOM=7,TSHB2 S SHBT=7 Q
 ....I JJOM=7,HAG3 S SHBT=7 Q
 ....
 ....I JJOM=1,TSHB2,N1<TSHB2 S SHBT=1 Q
 ....I JJOM=1,TSHB2,N1'<TSHB2 S SHBT=0 Q
 ..
 ..
 ..I $G(@$$^W4CLKPRM@("CNISA"))!'$D(MMM(D)) D
 ...S MMM(D)=""
 ...I JJOM>1,JJOM<6,'$D(SHBT("HAG")) K SHBT S SHBT=0
 ...I VAV,VN1="I",SHBT,TSHB1,N1<TSHB1,TSHB1-N1>7200 D
 ....S COLJ("AVV")=$G(COLJ("AVV"))+1
 ...I VAV,VN1="I",'SHBT S COLJ("AVV")=$G(COLJ("AVV"))+1
 ...I VAV,VN1="I",TSHB1,N1'<TSHB1!(TSHB1-N1<7200),SHBT D
 ....S COLJ("AVS")=$G(COLJ("AVS"))+1
 ...I 'VAV,VN1="I",SHBT S COLJ("AVS")=$G(COLJ("AVS"))+1
 ..
 ..;------- H1 - BEG.TIME , N1 - TIME IN NODE
 ..; M(1) - TOTAL , M(2) - EXIT , M(3) - ENTRANCE , M(4) - JOM, M(5) - DATE
 ..
 ..I VN1="I",OLDI<D D  S SUMD=0,OLDI=D
 ...I SUGMS=2,SUMD N H1,N1 I SUMD>0 S H1=0,N1=SUMD D ^W4LEVSUM(H1,N1,SUGMS)
 ..
 ..I VN1="I" S M(3)=$$T^%L1TIME(N1) D
 ...S H1=N1_"/"_$$^%L1DC(N,4) S COLJ("IN")=$G(COLJ("IN"))+1
 ..
 ..I VN1="I",N11'="",$G(@GLFILE@(STRING,N,N11))="I" D
 ...D PC K SHBT S SHBT=0,VAV=0 ;-- KNISA AHAREJ KNISA
 ..;
 ..I VN1="I",N11'?1N.N D  ;--- KNISA AHARONA BLI JACIA HAJOM
 ...N MAHAR,MHTM
 ...S MAHAR=$O(@GLFILE@(STRING,N)) I MAHAR="" D PC Q  ;-- LAST DAY
 ...D PC Q
 ..;
 ..
 ..I VN1="Z" S M(2)="*****" D PC K H1 ;--- SGIRAT JOM AUTOMATY
 ..;
 ..;
 ..I VN1="O" D  D CRHR D PC K H1 ;-- YACIA RAGILA
 ...S M(2)=$$T^%L1TIME(N1)
 ...I '$D(H1) S M(1)="?????" Q
 ...S H01=H1,N01=N1,RZN=N1-H1
 ...S TT=N1-H1+($$^%L1DC(N,4)-$P(H1,"/",2)*86400)
 ...I TT>86400 S M(1)="?????" D PC S SUMD=0 Q
 ...I TT<0 S TT=TT+86400
 ...S NN=TT
 ...S M(1)=$$SUM(NN) ;;$$T^%L1TIME(TT) ;-- M(1) - TOTAL
 ...I M(1)>16 D
 ....S M(1,"M")=M(1)_" ?"
 ....S M(1)=M(1)_" <span style=""color:red"">(?)</span>",M(1,"NOHB")=""
 ...;
 ...N SUMH S SUMH=$$TTD(M(1))*3600
 ...S SUM=SUM+SUMH,SUMD=SUMD+SUMH ;-- SUMD - SHAOT AVODA JOMI
 ...
 ...N SUMD0 S SUMD0=SUMD 
 ...;
 ...;;I VAV,TVAV,SHBT'=7 S RZN=0 D PROCVAV S VAV=0,H01=-1,N01=-1 Q  ; -- VH YOM 6 & HISH
 ...
 ...N MSHAAS S MSHAAS=+$$GET1^W4LEVPR(STRING,"MSHAAS")
 ...S PRSHBT=0
 ...
 ...I SHBT S RZN=0 D  K SHBT S SHBT=0,PRSHBT=1
 ....D HISHRZN
 ....I RZN<0 S RZN=RZN+86400
 ....
 ....S SUMD=SUMD-RZN
 ....
 ....;;I SUGMS=2,$G(@$$^W4PRM@("SHAOTS"))!$$PAPJ^W4PRM D  Q
 ....I SUGMS=2 D  Q
 .....N SHAOTS1,SHAOTS2
 .....S SHAOTS1=$$GET1^W4LEVKVZ($$SUG(STRING),"SHAA0")
 .....I 'SHAOTS1 S SHAOTS1=8.5
 .....S SHAOTS2=$$GET1^W4LEVKVZ($$SUG(STRING),"SHAA1")
 .....I 'SHAOTS2 S SHAOTS2=10.5
 .....;
 .....I RZN>(SHAOTS2*3600) D  Q
 ......S SUMGV(-2)=$G(SUMGV(-2))+(RZN-(SHAOTS2*3600))
 ......S SUMGV(-1)=$G(SUMGV(-1))+(SHAOTS2*3600-(SHAOTS1*3600))
 ......S SUMGV(0)=$G(SUMGV(0))+(SHAOTS1*3600)
 ......I SUMD>0,SHBT=7 S SUMGV(3)=$G(SUMGV(3))+SUMD,SUMD=0; -- 150 YOM RAGIL
 .....
 .....I RZN>(SHAOTS1*3600) D  Q
 ......S SUMGV(-1)=$G(SUMGV(-1))+(RZN-(SHAOTS1*3600))
 ......S SUMGV(0)=$G(SUMGV(0))+(SHAOTS1*3600)
 ......I SUMD>0,SHBT=7 S SUMGV($S(SUMD0>(SHAOTS2*3600):3,1:2))=$G(SUMGV($S(SUMD0>(SHAOTS2*3600):3,1:2)))+SUMD,SUMD=0
 .....
 .....S SUMGV(0)=$G(SUMGV(0))+RZN
 .....
 .....I SUMD0>(SHAOTS1*3600),SHBT=7,SUMD>0 D  ;;S SUMGV($S(SUMD0>(SHAOTS2*3600):3,1:2))=$G(SUMGV($S(SUMD0>(SHAOTS2*3600):3,1:2)))+SUMD,SUMD=0
 ......I SUMD0>(SHAOTS2*3600) D  Q
 .......N RZ2,RZ3 S RZ3=SUMD0-(SHAOTS2*3600) I RZ3<0 S RZ3=0
 .......S RZ2=SUMD0-RZ3-(SHAOTS1*3600) I RZ2<0 S RZ2=0
 .......S SUMGV(3)=$G(SUMGV(3))+RZ3
 .......S SUMGV(2)=$G(SUMGV(2))+RZ2
 .......S SUMD=SUMD-RZ3-RZ2 I SUMD<0 S SUMD=0
 ......
 ......I SUMD0>(SHAOTS1*3600) D  Q
 .......N RZ2
 .......S RZ2=SUMD0-(SHAOTS1*3600) I RZ2<0 S RZ2=0
 .......S SUMGV(2)=$G(SUMGV(2))+RZ2
 .......S SUMD=SUMD-RZ2 I SUMD<0 S SUMD=0
 ....
 ....S SUMGV(0)=$G(SUMGV(0))+RZN
 ...;
 ...I $G(H01)'<0,$G(N01)'<0,SUGMS=3 D ^W4LEVSUM(H01,N01,SUGMS) S PRSHBT=0 Q
 ..
 ..I N1="HAG" S LOAVN="b g" D LOAV(N1,LOAVN,$G(@GLFILE@(STRING,N,N1,"TSHL"))) ;-- COLJ("MHL")
 ..I N1="MHL" S LOAVN="d l g n" D LOAV(N1,LOAVN,$G(@GLFILE@(STRING,N,N1,"TSHL"))) ;-- COLJ("MHL")
 ..I N1="MHLY" S LOAVN="cli zlgn" D LOAV(N1,LOAVN,$G(@GLFILE@(STRING,N,N1,"TSHL"))) ;-- COLJ("MHLY")
 ..I N1="HF" S LOAVN="y t e g" D LOAV(N1,LOAVN,$G(@GLFILE@(STRING,N,N1,"TSHL")))
 ..I N1="ML" S LOAVN="mi`elin" D LOAV(N1,LOAVN,$G(@GLFILE@(STRING,N,N1,"TSHL")))
 ..I N1="HT" S LOAVN="melyz `ll zexcrd" D LOAV(N1,LOAVN,0)
 .K M,HR
 ;
 I SUGMS=2,SUMD>0 N H1,N1 S H1=0,N1=SUMD D ^W4LEVSUM(H1,N1,SUGMS) S SUMD=0,PRSHBT=0 ;--- BASIS+NOSAFOT
 ;
 I $G(@$$^W4CLKPRM@("CNISA")),'$G(@$$^W4CLKPRM@("SHNIC")) D
 .S COLJ("AV")=$G(COLJ("IN"))
 ;
 D PC
 ;
 ;-------------- PRINT TOTAL OF DAYS WHEN WORKER WASN'T IN PLACE BECAUSE ...
 ;
PCIT S SUMKSF=0,SUMHKDM=0,SUMBONUS=0,SUMSHON=0,SUMALL=0
 S TM=$$T^%L1TIME(SUM),M("TOT")="" ;-- ITOG
 S M(1)=$$SUM(SUM)
 S SHB1=$$GET1^W4LEVKVZ(SUG,"SHB1")
 ;------------------------- LEFI SHAOT
 ;
 I SUM D KAV
 M ^LV(STRING,"SUMGV")=SUMGV
 ;
 ;------------------------ BASIS + NOSAFOT
 I SUGMS=2 D  G M0
 .N TM,NN,MHR
 .;
 .S NN=0 F II=1:1 S NN=$O(SUMGV(NN)) Q:NN=""  D; -- YAMIM RAGILIM
 ..S TM=$$T^%L1TIME(SUMGV(NN)),M("SM")=3
 ..K M S M(1)=$$T(SUMGV(NN)) ;$$TTD(TM)
 ..
 ..I NN<6 D
 ...S M(4)=" "_$J(+$G(MGV0(NN-1)),2)_" - "_$J($G(MGV0(NN)),2)_" "
 ...S M(4,"LTR")=""
 ...N IND S IND="MSHAA"_(NN-1)
 ...S MHR=+$$GET1^W4LEVPR(STRING,IND)
 ...S MSCR(SUGMS,1,IND)=$G(MSCR(SUGMS,1,IND))+$$TTD(TM)
 ...S MSCR(SUGMS,1,IND,"MHR")=MHR
 ...I SUMGV(NN) D KSF(TM,MHR,NN-1)
 ..
 ..I NN>5 D
 ...S M(4)="('e) "_$J(+$G(MGVV(NN-6)),2)_" - "_$J($G(MGVV(NN-5)),2)_" "
 ...S M(4,"LTR")=""
 ...N IND S IND="MSHAAV"_(NN-6)
 ...S MHR=+$$GET1^W4LEVPR(STRING,IND)
 ...;;S MSCR(SUGMS,6,MHR)=$G(MSCR(SUGMS,6,MHR))+$$TTD(TM)
 ...S MSCR(SUGMS,6,"MSHAAV")=$G(MSCR(SUGMS,6,"MSHAAV"))+$$TTD(TM)
 ...S MSCR(SUGMS,6,"MSHAAV","MHR")=MHR
 ...I SUMGV(NN) D KSF(TM,MHR,1)
 .;
 .I $G(SUMGV(0))!$G(SUMGV(-1))!$G(SUMGV(-2)) D  Q
 ..K M S TM=$$T^%L1TIME(SUMGV(0)),M("SM")=3
 ..S M(1)=$$T(TM) ;$$TTD(TM)
 ..S M(4)=" ( y''n )" S MHRS=+$$GET1^W4LEVPR(STRING,"MSHAAS")
 ..S MSCR(SUGMS,0,"MSHAAS")=$G(MSCR(SUGMS,0,"MSHAAS"))+$$TTD(TM)
 ..S MSCR(SUGMS,0,"MSHAAS","MHR")=MHRS
 ..D KSF(TM,MHRS,2)
 ..;
 ..I $G(SUMGV(-1)) D
 ...K M
 ...S M(1)=$$T($G(SUMGV(-1))),M(4)="175% y''n",M("SM")=3
 ...S MSCR(SUGMS,-1,"MSHAAS")=$G(MSCR(SUGMS,-1,"MSHAAS"))+$$TTD(M(1))
 ...N MHRS1 S MHRS1=$J(MHRS*1.16667,2,2)
 ...S MSCR(SUGMS,-1,"MSHAAS","MHR")=MHRS1
 ...D KSF(M(1),MHRS1)
 ..
 ..I $G(SUMGV(-2)) D
 ...S M(1)=$$T($G(SUMGV(-2))),M(4)="200% y''n"
 ...S MSCR(SUGMS,-2,"MSHAAS")=$G(MSCR(SUGMS,-2,"MSHAAS"))+$$TTD(M(1))
 ...N MHRS2 S MHRS2=$J(MHRS*1.33333,2,2)
 ...S MSCR(SUGMS,-1,"MSHAAS","MHR")=MHRS2
 ...D KSF(M(1),MHRS2)
 ;
 ;------------------------- MISHMEROT
 ;
 I SUGMS=3 D  G M0
 .;;M ^LV(STRING,"MGV0")=MGV0
 .N TM,NN,MHR
 .S NN=0 F II=1:1 S NN=$O(SUMGV(NN)) Q:NN=""  D
 ..S TM=$$T^%L1TIME(SUMGV(NN)),M("SM")=3
 ..K M S M(1)=$$T(TM) Q:'SUMGV(NN)
 ..
 ..I NN<6 D
 ...S M(4)=" "_$J($G(MGV0(NN)),2)_" - "_$J($S($D(MGV0(NN+1)):MGV0(NN+1),1:MGV0(1)),2)_" "
 ...S M(4,"LTR")=""
 ...N IND S IND="MSHAAM"_NN
 ...S MHR=+$$GET1^W4LEVPR(STRING,IND)
 ...;;S MSCR(SUGMS,1,MHR)=$G(MSCR(SUGMS,1,MHR))+$$TTD(TM)
 ...S MSCR(SUGMS,1,IND)=$G(MSCR(SUGMS,1,IND))+$$TTD(TM)
 ...S MSCR(SUGMS,1,IND,"MHR")=MHR
 ...D KSF(TM,MHR)
 ..
 ..I NN>5 D
 ...I $G(MGVV(2)),'$G(MGVV(3)),$G(SHB1) S MGVV(3)=SHB1
 ...I '$G(MGVV(2)),$G(SHB1) S MGVV(2)=SHB1 K MGVV(3)
 ...S M(4)="('e) "_$J($G(MGVV(NN-5)),2)_" - "_$J($G(MGVV(NN-4)),2)_" "
 ...S M(4,"LTR")=""
 ...S MHR=+$$GET1^W4LEVPR(STRING,"MSHAAMV"_(NN-5))
 ...;;S MSCR(SUGMS,6,MHR)=$G(MSCR(SUGMS,6,MHR))+$$TTD(TM)
 ...S MSCR(SUGMS,6,"MSHAAV")=$G(MSCR(SUGMS,6,"MSHAAV"))+$$TTD(TM)
 ...S MSCR(SUGMS,6,"MSHAAV","MHR")=MHR
 ...D KSF(TM,MHR)
 .
 .I $G(SUMGV(0)) D  Q
 ..K M S TM=$$T^%L1TIME(SUMGV(0)),M("SM")=3
 ..;;Q:'(TM*60+$P(TM,":",2))
 ..S M(1)=$$T(TM) ;$$TTD(TM)
 ..S M(4)=" ( y''n )" S MHR=+$$GET1^W4LEVPR(STRING,"MSHAAS")
 ..;;S MSCR(SUGMS,0,MHR)=$G(MSCR(SUGMS,0,MHR))+$$TTD(TM)
 ..S MSCR(SUGMS,0,"MSHAAS")=$G(MSCR(SUGMS,0,"MSHAAS"))+$$TTD(TM)
 ..S MSCR(SUGMS,0,"MSHAAS","MHR")=MHR
 ..D KSF(TM,MHR)
 .Q
 ;
 ;------------------------- MASKORET JOMI
 ;
 I SUGMS=4 D  G M0
 .N MHR,MHRS,MHRV,JA
 .S MHR=+$$GET1^W4LEVPR(STRING,"MJOM")
 .S JA=$G(COLJ("AV"))
 .S MHRS=+$$GET1^W4LEVPR(STRING,"MJOMS")
 .S MHRV=+$$GET1^W4LEVPR(STRING,"MJOMV")
 .I MHRV S JA=JA-$G(COLJ("AVV"))
 .I MHRS S JA=JA-$G(COLJ("AVS"))
 .
 .I JA S:MHRV!MHRS M(4)="libx mei" D
 ..;;S MSCR(SUGMS,1,"MSHAA")=$G(MSCR(SUGMS,1,"MSHAA"))+$$TTD(M(1))
 ..S MSCR(SUGMS,1,"MJOM")=$G(MSCR(SUGMS,1,"MJOM"))+JA
 ..S MSCR(SUGMS,1,"MJOM","MHR")=MHR
 ..D KSF1(MHR,JA) ;D PC
 .
 .I MHRV,$G(COLJ("AVV")) S M(4)="'e mei" D
 ..;;S MSCR(SUGMS,6,"MSHAA")=$G(MSCR(SUGMS,6,"MSHAA"))+$$TTD(M(1))
 ..S MSCR(SUGMS,6,"MJOM")=$G(MSCR(SUGMS,6,"MJOM"))+COLJ("AVV")
 ..S MSCR(SUGMS,6,"MJOM","MHR")=MHRV
 ..D KSF1(MHRV,COLJ("AVV")) ;D PC
 .
 .I MHRS,$G(COLJ("AVS")) S M(4)="y''n" D
 ..;;S MSCR(SUGMS,0,"MSHAA")=$G(MSCR(SUGMS,0,"MSHAA"))+$$TTD(M(1))
 ..S MSCR(SUGMS,0,"MJOM")=$G(MSCR(SUGMS,0,"MJOM"))+COLJ("AVS")
 ..S MSCR(SUGMS,0,"MJOM","MHR")=MHRS
 ..D KSF1(MHRS,COLJ("AVS")) ;D PC
 ;
 ;------------------------- OKLAD
 I SUGMS=5 S SUMKS=$$GET1^W4LEVPR(STRING,"MHODESH") D  G M0
 .N DT1,DT2,SUMKS1 S DT1=$$^%L1DC(DAT1,4),DT2=$$^%L1DC(DAT2,4)
 .N DATS,DATF,DTS,DTF
 .S DATS=$$GET1^W4LEVPR(STRING,"DATS")
 .S DTS=$$^%L1DC(DATS,3)
 .S DATF=$$GET1^W4LEVPR(STRING,"DATF")
 .S DTF=$$^%L1DC(DATF,3)
 .I DTF-DTS>10 D
 ..I DTS,DT1<DTS S DT1=DTS
 ..I DTF,DT2>DTF S DT2=DTF
 .S RZN=30 I DT2-DT1<32,$E(DAT1,3,4)=$E(DAT2,3,4) D
 ..S RZN=$E($$^%L1DC($$LM^%L1DC(DT2),1),1,2)
 .S SUMKS1=SUMKS I RZN S SUMKS1=SUMKS*(DT2-DT1+1)/RZN
 .S MSCR(SUGMS,1,"MHODESH")=$G(MSCR(SUGMS,1,"MHODESH"))+$$TTD(M(1))
 .S MSCR(SUGMS,1,"MHODESH","MHR")=SUMKS1
 .I $G(FLSLR) S M(3)=$J(SUMKS1,2,2) S SUMKSF=SUMKS1 D PC Q
 .I '$G(FLSLR) S M(2)="zery k""dq" D PC
 ;
 I $O(SUMGV(""))'="",FLSLR D
 .S M(1)="g""y "_$J(SUMKSF,2,2),M(2)="k''dq",M("TOT")="" D PC
 ;
M0 ;
 ;
 ;--- MAHALOT, HUFSHOT, MILUIM
 ;
 I $G(SUGMS)<4,SUMALL D
 .N M S M("TOT")=""
 .;;S M(1)=$$T(SUM) ;$$T^%L1TIME(SUM)
 .S M(1)=$$T(SUMALL)
 .S M(2)=$$TV^%W1DICT($$^%W1LNG,"TOTALALLHOURS")
 .D PC K M
 ;
 S N=DAT1-1 D ^W4LEVPP
 ;
 S N1="" K M F  S N1=$O(PSUM(N1)) Q:N1=""  D
 .S M(1)=$S($G(FLSLR):$J($G(PTSH(N1)),2,2),1:"")
 .S M(4)="ini "_PSUM(N1),M(2)=$G(PNAME(N1))
 .S M("TOT")=""
 .S SUMKSF=SUMKSF+M(1) D PC
 ;
 S N=DAT1-1 ;,SUM=0
 N DT1,DT2,DT
 S DT1=$$^%L1DC(DAT1,4),DT2=$$^%L1DC(DAT2,4)
 ;
 F DT=DT1:1:DT2 S N=$$^%L1DC(DT,2) I $D(@GLFILE@(STRING,N,"BONUS")) D
 .K M S M(5)=$$^%L1DC(N,1) ;--- DATE
 .N TXT S TXT=$G(@GLFILE@(STRING,N,"BONUS","TXT"))
 .S M(2)=$S($L(TXT):"("_TXT_")",1:"")_" qepea"
 .S M(1)=$J(@GLFILE@(STRING,N,"BONUS","TSHL"),2,2)
 .S M("TOT")=""
 .S SUMBONUS=SUMBONUS+M(1) D PC
 ;
 F DT=DT1:1:DT2 S N=$$^%L1DC(DT,2) I $D(@GLFILE@(STRING,N,"SHON")) D
 .K M S M(5)=$$^%L1DC(N,1) ;--- DATE
 .N TXT S TXT=$G(@GLFILE@(STRING,N,"SHON","TXT"))
 .S M(2)=$S($L(TXT):"("_TXT_")",1:"")_" zepey"
 .S M(1)=$J(@GLFILE@(STRING,N,"SHON","TSHL"),2,2)
 .S M("TOT")=""
 .S SUMSHON=SUMSHON+M(1) D PC
 ;
 F DT=DT1:1:DT2 S N=$$^%L1DC(DT,2) I $D(@GLFILE@(STRING,N,"HKDM")) D
 .K M S M(5)=$$^%L1DC(N,1) ;--- DATE
 .N TXT S TXT=$G(@GLFILE@(STRING,N,"HKDM","TXT"))
 .S M(2)=$S($L(TXT):"("_TXT_")",1:"")_" dncwn"
 .S M(1)=$J(-@GLFILE@(STRING,N,"HKDM","TSHL"),2,2)
 .S M("TOT")=""
 .S SUMHKDM=SUMHKDM-M(1) D PC
 ;
 F II="NESIOT","ATMADA","REHEV","ADDS","BIGUD" D
 .S VL=$$GET1^W4LEVPR(STRING,II) Q:'VL
 .S M(1)=$J(VL,2,2)
 .S SUMKSF=$G(SUMKSF)+VL
 .S M(2)=$$NMRKV^W4LEVPR(STRING,II)
 .S M("TOT")="" D PC
 ;
 G:'$G(FLSLR) Z
 ;
 S M(1)=$J(SUMKSF+SUMBONUS+SUMSHON-SUMHKDM,2,2),M(2)=" melyzl",M("TOT")="" D PC
Z ;
 K M I $G(COLJ("AV")) D
 .S M(1)=$G(COLJ("AV"))_"  ",M(2)=" dcear ini k""dq",M("TOT")=""  D PC
 ;
 I '$G(@$$^W4CLKPRM@("KNISA")),$G(COLJ("IN")) D
 .K M S M(1)=$G(COLJ("IN"))_"  ",M(2)=" zeqipk k""dq",M("TOT")="" D PC
 ;
 I '$D(COMPUT) D
 .D WST("</table>")
 .D ^W4MDPPC
 .;;I '$G(%ARG("FLDAF")) D S1($C(10,10,10,10))
 ;
 I $G(FLDATA) S SHOLD=SH+1
 Q
 ;
END ;;K @$$^W4MAIN("TMPS111")
 Q
 ;
TSHBHAG ;
 I HAG2 S TSHB3=$$TH($P(HAG2,"\",2)),TSHB1=$$TH($P(HAG2,"\",1)) D  Q
 .I JJOM'=7 S TSHB2=""
 .I HAG3 S TSHB3=""
 .I HAG1,JJOM'=6 S TSHB1=""
 I HAG3 S TSHB1=$$TH($P(HAG3,"\",1)),TSHB2="",TSHB3="" Q  ; MAHAR
 I HAG1 S TSHB3=$$TH($P(HAG1,"\",2)) D  Q  ; HAG ETMOL
 .I JJOM<6 S TSHB1="",TSHB2=""
 Q
 ;
HISHRZN ;
 S (H01,N01)=-1
 N DVH S DVH=$P(H1,"/",2)
 I 'TSHB1,'TSHB2,'TSHB3 S RZN=N1-H1 Q
 ;
 I SHBT=6 D  Q
 .I 'TSHB1 S RZN=N1-H1 Q
 .I H1<TSHB1 D  Q
 ..I N1<TSHB1,N1>H1 S N01=TSHB1,H01=+H1,RZN=0 Q
 ..S RZN=N1-TSHB1,N01=TSHB1,H01=+H1
 .S RZN=N1-H1
 ;
 I JJOM=1,TSHB2 D  Q
 .I N1<TSHB2 D  Q
 ..S RZN=N1-H1
 .S RZN=TSHB2-H1
 ;
 I SHBT=7 D  ; -- KNISA BE SHABAT
 .I DVH=$$^%L1DC(N,4)!'DVH D  Q  ;--- KNISA BE OTO YOM
 ..I TSHB3,N1>TSHB3,SHBT=7 D  Q
 ...I JJOM=6,N1>TSHB1 S RZN=N1-H1 Q
 ...I HAG3 S RZN=N1-H1 Q
 ...S RZN=TSHB3-H1 S H01=TSHB3
 ..I TSHB3,N1'>TSHB3 D  Q ;
 ...S RZN=N1-H1 ;
 ..S RZN=N1-H1
 .;
 .I DVH,DVH<$$^%L1DC(N,4) D  Q  ;--- KNISA YOM KODEM
 ..I $G(HAG2) S RZN=N1-H1 Q  ; -- HAYOM GAM HAG
 ..I TSHB3 D  Q
 ...I H1<TSHB3 D  Q
 ....I N1>TSHB3!(N1<H1) S RZN=TSHB3-H1 S H01=TSHB3 Q  ; -- WAS ,'$G(HAG1)
 ....S RZN=N1-H1
 ..I TSHB2,N1<TSHB2 D  Q
 ...S RZN=N1-H1
 ..I TSHB2 D  Q
 ...S RZN=TSHB2-H1,H01=TSHB2
 ..S RZN=N1-H1
 Q
 ;
CLOSE ;
 Q
 ;
LOAV(N1,LOAVN,TSH) ;
 S M(1)=LOAVN,M("TOT")="" D PC
 S COLJ(N1)=$G(COLJ(N1))+1
 S PSUM(N1)=$G(PSUM(N1))+1
 S PTSH(N1)=$G(PTSH(N1))+TSH
 I LOAVN'["["!(LOAVN'["]") S LOAVN="[ "_LOAVN_" ]"
 S PNAME(N1)=LOAVN
 Q
 ;
T(TT) Q:TT<0 ""  Q $$SUM(TT)  ;Q $$T^%L1TIME(TT)
 Q
TH(TT) Q:TT<0 ""  I TT[":" Q $P(TT,":")*3600+($P(TT,":",2)*60)
 I '$$CLOCKMIN Q TT*3600
 Q TT
 ;
TTD(TT) Q:TT<0 ""  I TT[":" Q $J($$TH(TT)/3600,2,2)
 Q TT
 ;
WRONGHR ;
 S M(2)=$$H2U^%L1FRM("! micaer zveaw zlaha oekp excbed `l zery")
 S M(2,"RED")=1,M(2,"ATN")="" D PC
 Q
 ;
PC Q:$D(COMPUT)  Q:'$D(M)
 N OKPC S OKPC=0
 ;;ZWR M
 N I F I=%CPOZ:-1:1 D
 .N VL S VL=$TR($G(M(I))," ","")
 .I VL'?.P,VL'="k""dq",VL'="zeryk""dq",'$D(M(I,"ATN")),VL'="00:00" D
 ..I VL'="melyzl",$TR(VL,"0.","")'="",$P(VL,"=",2)'?1"0.0"."0" S OKPC=1 Q
 Q:'OKPC
 ;;W "  OKPC="_OKPC,!
 ;
 S SH=SH+1,SH1=SH1+1 I SH=1 D SHAP($G(DAF))
 ;
 S ST="<tr "
 S ST=ST_" style=""color:black"
 I $D(M("TOT")) S ST=ST_";background-color:lightyellow;font-weight:bold"
 ;;I $G(STRING),$$DELIS^W4PRM S ST=ST_";cursor:pointer"
 I $G(STRING),'$G(%ARG("FROMRPR")) S ST=ST_";cursor:pointer"
 S ST=ST_""" "
 ;;I $G(STRING),$$DELIS^W4PRM D
 I $G(STRING),'$G(%ARG("FROMRPR")) D
 .N DAT S DAT=$G(M(5))
 .I DAT="",$G(N)?6N S DAT=$$^%L1DC(N,1)
 .S ST=ST_" onClick=""ClickOved('"_STRING_"','"_DAT_"')"" "
 S ST=ST_" >"
 ;
 S STM=""
 N I F I=%CPOZ:-1:1 D
 .S ST=ST_"<td "_$S($D(M(I,"LTR")):" dir=""LTR"" align=""right""",1:"")_" >&nbsp;&nbsp;"_$$RKV(I)_"&nbsp;&nbsp;</td>"
 .N MI S MI=$G(M(I)) I $D(M(I,"M")) S MI=M(I,"M")
 .S STM=$J(MI,MPOS(I))_" "_STM
 ;
 I $$HR,'$$INPHR D
 .I $L($G(HR))!$L($G(M("HR"))) D  Q
 ..N VL S VL=$$H2U^%L1FRM($G(HR))
 ..I $L($G(M("HR"))) S VL=VL_" "_M("HR")
 ..S ST=ST_"<td align=""right"" style=""color:red"" >&nbsp;&nbsp;"
 ..S ST=ST_VL_"&nbsp;&nbsp;</td>"
 .S ST=ST_"<td>&nbsp;</td>"
 ;
 I $$INPHR D
 .N VL
 .;;W "VL="_VL,! ; ***
 .S ST=ST_"<td align=""center"" >&nbsp;"
 .I '$G(STRING)!'$G(N)!($G(N1)="")!($G(M(5))="") S ST=ST_"</td>" Q
 .S VL=$G(@$$^W4GL("FILE")@(STRING,N,N1,"H"))
 .N IND S IND=STRING_"_"_N_"_"_N1
 .S ST=ST_"<input name=""inphr"" size=""40"" id=""inphr"_IND_""" value="""_$$H2U^%L1FRM(VL)_""" />&nbsp;</td>"
 ;
 S ST=ST_"</tr>"
 ;
 D WST(ST)
 ;
 K M Q
 ;
 ;
RKV(I) ;
 N RKV I '$D(M(I,"NOHB")) S RKV=$$H2U^%L1FRM($G(M(I)))
 I $D(M(I,"NOHB")) S RKV=M(I)
 I $D(M(I,"RED")),$G(M(I))'="" D
 .S RKV="<span style=""color:red;font-weight:bold"" >"_M(I)_"</span>"
 I RKV=""!($G(M(I))="") S RKV="&nbsp;"
 Q RKV
 ;
 ;
PAGE ;
 S PG=PG+1
 N CNTN S CNTN="" ;;I $D(PEREH) S CNTN=" jynd"
 D WST($$^%W1DICT("PAGE",PG_"<>"_CNTN))
 Q
 ;
TBPAGE ;
 D OPTBL
  D WST(" <tr>")
  D WST("  <td "_$$INV^%W1ALIGN_" >")
    D PAGE
  D WST("  </td>")
  D WST(" </tr>")
  D WST("</table>")
 Q
 ;
 ;
CRHR ;
 N SPANYAD S SPANYAD="<span style=""font-size:"_$$^W3FSZ(10)_""">"
 ;
 I $D(@GLFILE@(STRING,N,N1,"ARM")) D  Q
 .N VL,WHO,WHO1 S VL=$G(^("ARM")),WHO="",WHO1=""
 .I VL["^" S WHO=$P(VL,"^",2),VL=$P(VL,"^")  
 .I WHO'="" S WHO1=$$H2U^%L1FRM(WHO_" ici lr")
 .S M("HR")=SPANYAD_" [ "_$$H2U^%L1FRM(" ipci clwed")_" "_$ZD(VL,"24:60 DD.MM.YY")_" "_WHO1_" ]"_"</span>"
 ;
 I '(N1#100) D  Q
 .S M("HR")=SPANYAD_" [ "_$$H2U^%L1FRM("ipci clwed")_" ]"_"</span>"
 ;
 Q
 ;
 ;
SHAP(DAF) ;
 N I,TXT,PRSHAP S PRSHAP=1
 ;
 D OPTBL
 I FIRST,'$G(FRST),'$G(%ARG("FLDAF")) S STM=$C(10,10) ;;$G(%MDP("PG"))
 ;
 I '$G(DAF) D WST("<br /><br />") S SH1=SH1+2
 ;
 D WST(" <tr>")
 I FIRST,'$G(FRST) S STM=""
  D WST("  <td "_$$INV^%W1ALIGN_" >")
   I $G(DAF) D PAGE
  D WST("  </td>")
 D WST(" </tr>")
 ;
 D WST(" <tr>")
 D WST("  <td>")
  I FIRST S STM=$$CENTR^%L1FRM($G(MAS(2))_" "_$G(MAS(1)),40)
  D WST(MAS(1)_" "_$$H2U^%L1FRM(MAS(2)))
 D WST("  </td>")
 D WST(" </tr>")
 ;
 D WST(" <tr>")
 D WST("  <td>")
  I $G(SUG) D
  .I FIRST S STM=$$CENTR^%L1FRM($G(@$$^W4GL("LEVKVZ")@(SUG)),40)
  .D WST($$^%W1DICT("GROUP")_" "_SUG_" : "_$$H2U^%L1FRM($G(@$$^W4GL("LEVKVZ")@(SUG))))
 D WST("  </td>")
 D WST(" </tr>")
 ;
 D WST(" <tr>")
 D WST("  <td>")
  I FIRST S STM=$$CENTR^%L1FRM(MAS(5)_" : zxekyn beq",40)
  D WST($$H2U^%L1FRM(MAS(5)_" : zxekyn beq"))
 D WST("  </td>")
 D WST(" </tr>")
 ;
 D WST(" <tr>")
 D WST("  <td>")
  I FIRST S STM=$$CENTR^%L1FRM(MAS(4)_" cr "_MAS(3)_"-n",40)
  D WST($$^%W1DICT("FROM")_" "_MAS(3)_" "_$$^%W1DICT("TO")_" "_MAS(4))
 I FIRST S STM=""
 D WST("  </td>")
 D WST(" </tr>")
 D WST("</table>")
 D WST("<br />")
 S SH1=SH1+7,SH=SH+7
 ;
 S PRSHAP=2
 D OPTBL1
 D WST(" <tr>")
  D WST("<th>")
   D WST($$^%W1DICT("DATE"))
  D WST("</th>")
  D WST("<th>")
   D WST($$^%W1DICT("DAY"))
  D WST("</th>")
  D WST("<th>")
   D WST($$^%W1DICT("ENTRANCE"))
  D WST("</th>")
  D WST("<th>")
   D WST($$^%W1DICT("EXIT"))
  D WST("</th>")
  D WST("<th>")
   N STM0
   I FIRST S STM="  k""dq  : d`ivi : dqipk : mei :  jix`z ",STM0=STM
   S MPOS(1)=8,MPOS(2)=7,MPOS(3)=7,MPOS(4)=5,MPOS(5)=8
   D WST($$^%W1DICT("TOTAL"))
  I FIRST S STM=" "_$TR($J("",$L(STM0)-1)," ","-")
  D WST("</th>")
  ;
  I $$HR!$$INPHR D
  .D WST("<th>"_$$^%W1DICT("COMMENT")_"</th>")
 D WST("</tr>")
 S FRST=0
 Q
 ;
 ;
KSF(TT,MHR,NN) ; ---- LEFI SHAOT
 N TTSEC,TTSEC0,TTSEC1,TTMAX
 S TTSEC=TT*3600+($P(TT,":",2)*60)
 N GWHOUR S GWHOUR=$G(@$$^W4PRM@("GWHOUR"))
 I $G(DAT1),$G(DAT2),$E(DAT1,1,4)'=$E(DAT2,1,4) S GWHOUR=0
 S TTMAX=GWHOUR*3600
 S SUMALL=SUMALL+TTSEC
 ;
 S TTSEC1=0
 ;
 I $G(SUGMS)=2,$G(NN)=0,TTMAX,TTSEC>TTMAX D
 .S TTSEC1=TTSEC-TTMAX
 .S TTSEC=TTMAX
 .S TT=$$T^%L1TIME(TTSEC)
 .S M(1)=$$SUM(TTMAX)
 .S M125=M(1)
 ;
 S M("TOT")=""
 ;
 I '$G(MHR)!'$G(FLSLR),'TTSEC1 D  Q
 .N M1 S M1=M(1)
 .S M(2)=$S($G(NN):"",1:$$TV^%W1DICT($$^%W1LNG,"TOTALHOURS"))
 .S M(3)=$S($G(NN)=1:"125%",$G(NN)=2:"150%",1:"")
 .D PC K M
 .
 .I $G(M125),$G(NN)=1 D
 ..S M(1)=$$SUMH(M125,M1)
 ..S M(2)=""
 ..S M(3)=$S($G(NN)=1:"125% k""dq")
 ..S M("TOT")=""
 ..D PC
 ..S M125=0
 ;
 I '$G(MHR)!'$G(FLSLR),TTSEC1 D
 .S M(2)=$$TV^%W1DICT($$^%W1LNG,"TOTALHRBASE",GWHOUR)
 .D PC K M
 ;
 I $G(MHR),$G(FLSLR) D
 .S SUMKS=$J(TT*MHR+($P(TT,":",2)/60*MHR),2,2)
 .S SUMKSF=SUMKSF+SUMKS
 .S M("TOT")=""
 .S M(2)="*"_$J(MHR,5,2)_" = "_$J(SUMKS,7,2)
 .;;S M(3)=$$TV^%W1DICT($$^%W1LNG,"TOTAL")
 .S M(3)=$S($G(NN)=1:"125%",$G(NN)=2:"150%",1:"")
 .N M1 S M1=$G(M(1))
 .S NOFLDATA="" D PC K NOFLDATA K M
 .
 .I $G(NN)=1,$G(M125) D
 ..S M(1)=$$SUMH(M125,M1)
 ..S M(2)="*"_$J(MHR,5,2)_" = "_$J($$SUMH(M125,M1,1)*MHR,7,2)
 ..S M(3)=$S($G(NN)=1:"125% k""dq")
 ..S M("TOT")=""
 ..S NOFLDATA="" D PC K NOFLDATA
 ..S M125=0
 ;
 I TTSEC1,$G(NN)=0,$G(STRING) D
 .S M("TOT")=""
 .S TT=$$T^%L1TIME(TTSEC1)
 .S M(1)=$$SUM(TTSEC1),M125=M(1)
 .N IND S IND="MSHAA1"
 .S MHR=+$$GET1^W4LEVPR(STRING,IND)
 .
 .I '$G(MHR)!'$G(FLSLR) D  Q
 ..S M(2)=$$TV^%W1DICT($$^%W1LNG,"TOTALHREXTRA",GWHOUR)
 ..S M(3)="125%"
 ..D PC K M
 .;
 .I $G(MHR),$G(FLSLR) D
 ..S SUMKS=$J(TT*MHR+($P(TT,":",2)/60*MHR),2,2)
 ..S SUMKSF=SUMKSF+SUMKS
 ..S M(2)="*"_$J(MHR,5,2)_" = "_$J(SUMKS,7,2)
 ..;;S M(3)=$$TV^%W1DICT($$^%W1LNG,"TOTALHREXTRA")
 ..S M(3)="125%"
 ..S M(4)=$$TV^%W1DICT($$^%W1LNG,"TOTALHREXTRA",GWHOUR)
 ..S NOFLDATA="" D PC K NOFLDATA
 ;
 K M
 Q
 ;
 ;
KSF1(MHR,JAVD) ; ----- LEFI JAMIM
 I '$G(MHR)!'$G(FLSLR) Q
 S SUMKS=$J(JAVD*MHR,2,2)
 S M("TOT")=""
 S M(1)=$J(SUMKS,2,2),M(2)="= "_JAVD_" * "_$J(MHR,2,2)
 S M(3)=$$TV^%W1DICT($$^%W1LNG,"TOTAL")
 D PC
 S SUMKSF=SUMKSF+SUMKS
 Q
 ;
PGBREAK(PR) ;
 I $G(PR) D S1("") N STM S STM=$C(10,10,10,10)_$G(%MDP("CUT")) ;;I $G(STRING) S ^AA("W4LEVTYP-CUT",STRING)=""
 D WST("<p style=""page-break-before:always"">")
 S SH1=0
 Q
 ;
SUM(SEC) ;
 I SEC[":",$$CLOCKMIN Q SEC
 I SEC[":",'$$CLOCKMIN S SEC=$$TH(SEC)
 I $$CLOCKMIN Q $$T^%L1TIME(SEC)
 N DR S DR=$$DRCLK^W4PRM
 I 'DR S DR=2
 Q $J(SEC/3600,DR,DR)
 ;
SUMHR(HR) ;
 I HR[":",$$CLOCKMIN Q HR
 I HR'[":",$$CLOCKMIN Q $$T^%L1TIME(HR*3600)
 Q $$TTD(HR)
 ;
MXTM(RZN,STRING) ;
 I '$G(STRING) Q RZN
 N MX S MX=$$MAXTIME(STRING)
 I 'MX Q RZN
 I RZN>(MX*60) S RZN=MX*60
 Q RZN
 ;
CLOCKMIN(STAM) ;
 ;;I $G(@$$^W4PRM@("CLOCKMIN")) Q 1
 I '$$GETP^%W1PRM("CURSHOW") Q 1
 Q 0
 ;
PROCVAV ;
  N H01,N01
  I $G(TSHB1),N1>TSHB1 S RZN=TSHB1-H1,H01=H1,H1=TSHB1,N01=TSHB1
  E  S RZN=N1-H1,H01=H1,N01=N1
  I RZN<0 S RZN=RZN+86400
  S RZN=$$MXTM(RZN,STRING)
  S SUMD=SUMD-RZN
  I SUGMS'=2,SUGMS'=3 S SUMGV(6)=$G(SUMGV(6))+RZN
  ;
  I SUGMS=2 D
  .N MGV,I,R0,R1,R2 S (R0,R1,R2)=0
  .F I=1:1:3  S MGV(I)=MGVV(I)*3600
  .I RZN'>MGV(1) S R0=RZN
  .I RZN>MGV(1),RZN'>MGV(2) S R1=RZN-MGV(1),R0=MGV(1)
  .I RZN>MGV(2) S R2=RZN-MGV(2),R1=MGV(2)-MGV(1),R0=MGV(1)
  .S SUMGV(6)=$G(SUMGV(6))+R0
  .S SUMGV(7)=$G(SUMGV(7))+R1
  .S SUMGV(8)=$G(SUMGV(8))+R2
  ;
  N SUMGV1 I SUGMS=3 D
  .D
  ..N SUMGV,MGV0
  ..F I=1:1:3 S MGV0(I)=$$GET1^W4LEVKVZ(SUG,"SHAAMV"_I)
  ..D ^W4LEVSUM(H01,N01,SUGMS)
  ..S MAC1="SUMGV",MAC2="SUMGV1" D ^%S1GC1
  .N NN S NN="" F  S NN=$O(SUMGV1(NN)) Q:NN=""  S SUMGV(NN+5)=$G(SUMGV(NN+5))+SUMGV1(NN)
  .K SUMGV1
  Q
  ;
MAXTIME(COD) ;
 S SUGMS=$P($G(^NAME(COD)),"\",2)
 I SUGMS'=1 Q ""
 Q $G(^LEV("MAXTIME"))
 ;
WST(ST) ;
 I $G(ST)="\/" K ST
 I $D(ST),$D(LEVDM) D S1(ST) Q
 ;
 I $D(ST) D
 .I ST["<tr" D
 ..I SH1>RSIZE D PEREH
 .W ST,!
 ;
 I $D(STM) D
 .D S1(STM) K STM
 Q
 ;
 ;
S1(ST) ;
 N IND S IND=$O(@$$^W4MAIN("TMPS111")@(999999),-1)+1
 S @$$^W4MAIN("TMPS111")@(IND)=ST
 S @$$^W4MAIN("S11")@(IND)=ST
 Q
 ;
PEREH ;
 ;;I '$$GETP^%W1PRM("PRINTREPBACK") Q
 N PEREH S PEREH=""
 D WST("</table>")
 D WST("<br /><br />")
 S FIRST=0 ;;D ^W4MDPPC
 D PGBREAK(0)
 D
 .I '$G(PRSHAP) D SHAP(1) Q
 .I $G(PRSHAP)=1 D TBPAGE,OPTBL Q
 .D TBPAGE,OPTBL1 Q
 Q
 ;
OPTBL ;
 N ST S ST="<table dir="""_$$^%W1DIR_""" width=""70%"" "
 S ST=ST_"style=""text-align:center;font-weight:bold"" "
 S ST=ST_" >"
 D WST(ST)
 Q
 ;
OPTBL1 ;
 D WST("<table dir="""_$$^%W1DIR_""" width=""70%"" border=""1"" cellspacing=""0"">")
 Q
 ;
HR(STAM) ;
 Q $$GETP^%W1PRM("HRCLOCK")
 ;
INPHR(STAM) ;
 Q $$GETP^%W1PRM("INPCMNT")
 ;
SAVE(PRM) ; 
 N ID,VL,STRING,DAT,TM
 S ID=$P($P(PRM,";"),"inphr",2)
 S VL=$P(PRM,";",2)
 S VL=$$INVH^%L1FRM(VL)
 S STRING=$P(ID,"_")
 S DAT=$P(ID,"_",2) 
 S TM=$P(ID,"_",3) 
 N GLFILE S GLFILE=$$^W4GL("FILE")
 I 'STRING!'DAT!(TM="") Q 0
 D
 .I VL="" K @GLFILE@(STRING,DAT,TM,"H") Q
 .S @GLFILE@(STRING,DAT,TM,"H")=VL
 Q 1
 ;
KAV ;
 S STM=" "_$TR($J("",38)," ","-"),ST="\/" D WST(ST)
 Q
 ;
SUMH(HR1,HR2,DEC)
 N SEC1,SEC2,SEC
 S SEC1=$$TH(HR1)
 S SEC2=$$TH(HR2) 
 S SEC=SEC1+SEC2
 I $G(DEC) Q $J(SEC/3600,2,2)
 Q $$SUM(SEC)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

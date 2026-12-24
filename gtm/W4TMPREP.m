W4TMPREP ; [ 14.09.25 14:20 ] [ 17.02.25 02:19 ] [ 03.02.25 05:46 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 I $G(%ARG("SHOW"))=0 Q
 D ^W4IN
 D ^%W1ARG I '$G(MEDAT),'$G(ADDAT) Q
 S D1=$$^%L1DC(MEDAT,3)
 S D2=$$^%L1DC(ADDAT,3)
 ;
 D FRM
 ;
 D DIVEX
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
 W "<p style=""font-size:"_$$^W3FSZ(14)_""">",!
  W $$^%W1DICT("TMPREPREPORT",MEDAT_"<>"_ADDAT)
 W "</p>",!
 ;
 D TMP
 ;
 W "<table dir="""_$$^%W1DIR_""" align=""center"" width=""80%"" >",!
 W "<tr>",!
  W "<th>"
    W $$^%W1DICT("DATE")
  W "</th>"
  W "<th>"
    W $$^%W1DICT("ORDER")
  W "</th>"
  W "<th>"
    W $$^%W1DICT("MAKOR")
  W "</th>"
  W "<th>"
    W $$^%W1DICT("STARTPREPTIME")
  W "</th>"
  W "<th>"
    W $$^%W1DICT("FINPREPTIME")
  W "</th>"
  W "<th>"
    W $$^%W1DICT("PREPTIME")
  W "</th>"
 W "</tr>",!
 ;
 N A
 S DT="" F  S DT=$O(@TMP@(DT)) Q:DT=""  D 
 .S HZ="" F  S HZ=$O(@TMP@(DT,HZ)) D:HZ="" AVR  Q:HZ=""  D  
 ..S A=$G(^(HZ))
 ..W "<tr>",!
 .. W "<td style=""text-align:center"">"  
 ..  W $ZD(DT,"DD.MM.YY") 
 .. W "</td>"
 ..
 .. W "<td "_$$^W4TOUCH_" = ""ShowOrd('"_HZ_"')"" style=""cursor:pointer"" >"  
 ..  W HZ
 .. W "</td>"
 ..
 .. W "<td>"
 ..  W $$H2U^%L1FRM($P(A,"\")) ; -- MAKOR
 .. W "</td>"
 ..
 .. W "<td style=""text-align:center"">"  
 ..  W $P(A,"\",2) ; -- TM PC
 .. W "</td>"
 ..
 .. W "<td style=""text-align:center"">"  
 ..  W $P(A,"\",3) ; -- TM PREP
 .. W "</td>"
 ..
 .. W "<td style=""text-align:center"">"  
 ..  W $P(A,"\",4) ; -- DIF
 .. W "</td>"
 ..
 ..W "</tr>",! 
 ;
 W "</table>",!
 W "</div>",!
 ;
 K @$$^W4MAIN("TMP"),@$$^W4MAIN("TMPPC")
 Q
 ;
 ;
FRM ;
 N DT,K,HZ,SDIF,MKR,MKR1,TMPC,TMPREP,DIF,DIFM,ST,I,K,DT,SDIF
 D TMP
 K @TMP
 ;
 S I=0
 ;
 D CRTMPPC(D1,D2)
 ;
 S DLVPREPN=0
 ;
 F DT=D1:1:D2 D
 .S K=0,SDIF=0
 .S HZ="" F  S HZ=$O(@$$^W4GL("W4LINKD")@(DT,HZ)) Q:HZ=""  D
 ..I $$HZM^W4MSL(HZ) D FRMHZ(HZ)
 .I $D(REST) D
 ..S HZ="" F  S HZ=$O(@$$^W4REF@(DT,HZ)) Q:HZ=""  D
 ...I $$HZM^W4MSD(HZ) D FRMHZ(HZ)
 .I K S AVR(DT)=$J(SDIF/K,2,2)
 Q
 ;
 ;
FRMHZ(HZ) ;
 N MKR,MKR1,TMPC,TMPREP,DIF,DIFM,ST
 S MKR=$$MKRDLV^W4HZMST(HZ),MKR1=""
 I MKR S MKR1=$G(@$$^W4GL("W3MKR")@(MKR))
 S TMPC=$$TMPC(HZ,DT)
 S TMPREP=$$TMRD(HZ,DT)
 I TMPC=""!(TMPREP="") Q
 S DIF=$$DIF^%L1TIME(TMPREP,TMPC,1) Q:'DIF
 S DIFM=$J(DIF/60,2,2) Q:DIFM<$$MINTIME(HZ)  ; -- 09/01/25
 S ST=MKR1_"\"_$$T^%L1TIME(TMPC)_"\"_$$T^%L1TIME(TMPREP)_"\"_$$TMIN^%L1TIME(DIFM)
 I TMPC,TMPREP S K=K+1,SDIF=SDIF+DIFM
 I DIFM'>$$NORMPREP S DLVPREPN=DLVPREPN+1
 S I=I+1,@TMP@(DT,HZ)=ST
 Q
 ;
AVR ; 
 S AVRTM=""
 I $D(AVR(DT)) S AVRTM=AVR(DT)
 ;
 W "<tr style=""font-weight:bold;background-color:yellow"">",!
  W "<td>&nbsp;</td>"
  W "<td>&nbsp;</td>"
  W "<td>&nbsp;</td>"
  W "<td>&nbsp;</td>"
  W "<td style=""text-align:center"">"_$$^%W1DICT("AVRGPREPTIME")_"</td>"
  W "<td style=""text-align:center"">"  
   W $$TMIN^%L1TIME(AVRTM) 
  W "</td>"
 W "</tr>",!
 Q 
 ;
TMP ; 
 S TMP=$$^W4MAIN("TMP")
 Q
 ;
DIVEX ;
  W "<div id=""excel"">",!
   D FRMEX
   D DIVEXC^W4SVEX("TMP")
  W "</div>",!
 Q
 ;
 ;
FRMEX ;
 N (JB,%ARG,%REM)
 D TMP,TMPREP
 K @TMPREP
 ;
 S LNG="H",DLM=","
 ;
 S HD=$$TV^%W1DICT(LNG,"DATE")_DLM
 S HD=HD_$$TV^%W1DICT(LNG,"ORDER")_DLM
 S HD=HD_$$TV^%W1DICT(LNG,"MAKOR")_DLM
 S HD=HD_$$TV^%W1DICT(LNG,"STARTPREPTIME")_DLM
 S HD=HD_$$TV^%W1DICT(LNG,"FINPREPTIME")_DLM
 S HD=HD_$$TV^%W1DICT(LNG,"PREPTIME")
 ;
 S @TMPREP@("HD")=$$REV(HD,DLM)
 ;
 S I=0
 S DT="" F  S DT=$O(@TMP@(DT)) Q:DT=""  D
 .S HZ="" F  S HZ=$O(@TMP@(DT,HZ)) Q:HZ=""  D
 ..S A=$G(^(HZ))
 ..S ST=$ZD(DT,"DD.MM.YY")_"\"_HZ_"\"_A
 ..S ST1=$$REV(ST,"\")
 ..S I=I+1,@TMPREP@(I)=$TR(ST1,"\",",")
 ;
 D ^W4SVEX("TMP")
 Q
 ;
TMPREP ;
 D TMPREP^W4SVEX
 Q
 ;
REV(ST,DLM) ; 
 N ST1 S ST1="" 
 N I F I=$L(ST,DLM):-1:1 S ST1=ST1_$P(ST,DLM,I)_DLM
 S ST1=$E(ST1,1,$L(ST1)-1) 
 Q ST1 
 ;
TMPC(HZ,DT) ; 
 N TMPC,BON
 S TMPC=$G(@$$^W4ORD@(HZ,"PCAFTPAY"))
 N TMPPC S TMPPC=$$^W4MAIN("TMPPC") 
 I $D(@TMPPC@(HZ)) D
 .N A S A=$G(^(HZ))
 .N D S D=$P(A,"\") I DT'=D Q
 .N ZMAN S ZMAN=$P(A,"\",2)
 .S TMPPC=$E(ZMAN,1,5)_","_$E(ZMAN,6,10)
 Q TMPC
 ;
TMRD(HZ,DT)  
 N TMRD S TMRD=$G(@$$^W4ORD@(HZ,"READY"))
 N TMPPC S TMPPC=$$^W4MAIN("TMPPC") 
 I $D(@TMPPC@(HZ)) D
 .N A S A=$G(^(HZ))
 .N D S D=$P(A,"\") I DT'=D Q
 .N ZMAN S ZMAN=$P(A,"\",3)
 .S TMRD=ZMAN
 Q TMRD 
 ;
CRTMPPC(D1,D2) ;
 N BON S BON=$$^W4GL("W4BONA")
 N TMPPC S TMPPC=$$^W4MAIN("TMPPC") K @TMPPC
 N DT F DT=D1:1:D2 D
 .I $D(@BON@(DT)) D
 ..N N,ZMAN,ORD,TIME
 ..S N="" F  S N=$O(@BON@(DT,N)) Q:N=""  D
 ...S ZMAN="" F  S ZMAN=$O(@BON@(DT,N,ZMAN)) Q:ZMAN=""  D
 ....S ORD="" F  S ORD=$O(@BON@(DT,N,ZMAN,ORD))  Q:ORD=""  D
 .....S TIME=$G(^(ORD))
 .....I '$D(@TMPPC@(ORD)) S @TMPPC@(ORD)=DT_"\"_ZMAN 
 .....S $P(@TMPPC@(ORD),"\",3)=TIME
 Q
 ;
NORMPREP() ; 
 Q 3
 ;
MINTIME(HZ) ; 
 N MINMANA S MINMANA=.5
 N MINTIME S MINTIME=0
 ;
 N N,A,A1,CD,CDT,QN,QNT
 S N="" F  S N=$O(@$$^W4ORD@(HZ,N)) Q:N=""  I N D
 .S A=$G(^(N)),CD=$P(A,"\"),QN=$P(A,"\",5)
 .I $$TNR(CD) S MINTIME=MINTIME+(QN*MINMANA) ;;W "CD="_CD_"  QN="_QN,! ; ***
 .I '$$^W4EZAT(CD) Q
 .S CDT="" F  S CDT=$O(@$$^W4ORD@(HZ,N,CDT)) Q:CDT=""  I CDT D
 ..S A1=$G(^(CDT))
 ..S QNT=$P(A1,"\",3)
 ..I $$TNR(CDT) S MINTIME=MINTIME+(QNT*MINMANA) ;;W "CDT="_CDT_" QNT="_QNT,! ; ***
 I MINTIME<1 S MINTIME=1
 Q MINTIME
 ;
 ;
TNR(CD) ; 
 N A S A=$$PRINTIG^W3PRMDP(CD) 
 I +$P(A,">"),$P(A,">",2) Q 1 
 Q 0 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

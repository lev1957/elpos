W4GAPZ(DT1,DT2) ; [ 24.07.22 14:06 ] [ 18.07.22 15:32 ] [ 17.07.22 15:14 ] 
 N (JB,%ARG,%REM,DT1,DT2)
 I $G(%ARG("SHOW"))=0 Q
 ;
 N GLS S GLS=$$^W4MAIN("TMPS111") K @GLS
 S DLM="|",DR=1
 ;
 S DT1=$$^%L1DC(DT1,3)
 S DT2=$$^%L1DC(DT2,3)
 ;
 S WD01=14,WD02=5,WD03=9,WD04=9
 S WD11=12,WD12=5,WD13=7,WD14=5,WD15=6
 ;
 D SCOMP^W4TOT(DT1,DT2) ; --> VKIOSK,WOLT,TB,GUDIS,CIB,HNS,HNP,OTH,BIT,QNMSL,QNMSD
 ;
 S MZ=$$SUMZ(DT1,DT2,"F")
 S QMZ=$$SUMZ(DT1,DT2,"F#")
 S CHK=$$SUMZ(DT1,DT2,"GO")
 S QCHK=$$SUMZ(DT1,DT2,"GO#")
 S MVB=$$SUMZ(DT1,DT2,"GB")
 S QMVB=$$SUMZ(DT1,DT2,"GB#")
 S ISR=$$SUMZ(DT1,DT2,"V1")
 S QISR=$$SUMZ(DT1,DT2,"V1#")
 S VIZ=$$SUMZ(DT1,DT2,"V2")
 S QVIZ=$$SUMZ(DT1,DT2,"V2#")
 S DNR=$$SUMZ(DT1,DT2,"V3")
 S QDNR=$$SUMZ(DT1,DT2,"V3#")
 S AEX=$$SUMZ(DT1,DT2,"V4")
 S QAEX=$$SUMZ(DT1,DT2,"V4#")
 S LEUM=$$SUMZ(DT1,DT2,"V6")
 S QLEUM=$$SUMZ(DT1,DT2,"V6#")
 S ASR=$$SUMZ(DT1,DT2,"H")
 S QASR=$$SUMZ(DT1,DT2,"H#")
 ; 
 S HBMAS=$$HB(DT1,DT2)
 S QHBMAS=$P(HBMAS,"\",2),HBMAS=+HBMAS 
 ; 
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
  W "<p style=""font-weight:bold"" >" 
   D KOT(DT1,DT2) 
  W "</p>",!
  ;
  D TBLMAM
  ;
  I $$LMAM D
  .S TX=$$TV^%W1DICT($$^%W1LNG,"DATABEFORETAX")
  .D ^W4PCST(TX,1)
  W "<p></p>",! 
  ;
  D OPNTBL($$WD)
   W "<tr>" 
    W "<th>"_$$^%W1DICT("KINDOFPAYMENT")_"</th>"
    W "<th>"_$$^%W1DICT("ISKAOT")_"</th>"
    W "<th>"_$$^%W1DICT("TOTAL")_"</th>"
    W "<th>"_$$^%W1DICT("OFPDYON")_"</th>"
   W "</tr>",!
   ;
   S TX=$$HBR^%L1FRM($$TV^%W1DICT($$^%W1LNG,"KINDOFPAYMENT"),WD01)
   S TX=$$HBR^%L1FRM($$TV^%W1DICT($$^%W1LNG,"ISKAOT"),WD02)_DLM_TX
   S TX=$$HBR^%L1FRM($$TV^%W1DICT($$^%W1LNG,"TOTAL"),WD03-1)_" "_DLM_TX
   S TX=$$HBR^%L1FRM($$TV^%W1DICT($$^%W1LNG,"OFPDYON"),WD04-1)_" "_DLM_TX
   D KAV($L(TX))
   D ^W4PCST(TX,1)
   D KAV($L(TX))
   ;
   D TR("CASH",QMZ,MZ,MZ)
   D TR("CHECK",QCHK,CHK,CHK)
   D TR("MVBANK",QMVB,MVB,MVB)
   D TR("ISR",QISR,ISR,ISR)
   D TR("VISA",QVIZ,VIZ,VIZ)
   D TR("DINERS",QDNR,DNR,DNR)
   D TR("AEX",QAEX,AEX,AEX)
   D TR("LEUMI",QLEUM,LEUM,LEUM)
   ;
   D TR("SKIOSKCA",QPAIDCA,$$RKV(SPAIDCA,DT2),0)
   ;
   N N S N="" F  S N=$O(SMKR(N)) Q:N=""  D
   .S NM0=$G(@$$^W4GL("W3MKR")@(N))
   .S NM=$$H2U^%L1FRM(NM0)
   .I NM="" S NM="*** "_N,NM0=NM
   .D TR("!"_NM_"<>"_NM0,$G(MKRQN(N)),$$RKV(SMKR(N),DT2),0)
   ;
   D TR("CAJ",SCAOUTQ,$$RKV(SCAOUT,DT2),0)
   ;
   S SMAM=$$SUMMAM(DT1,DT2)
   S PDYON=MZ+CHK+MVB+ISR+VIZ+DNR+AEX+LEUM
   S QPDYON=QMZ+QCHK+QMVB+QISR+QVIZ+QDNR+QAEX+QLEUM
   D KAV(38)
   D TR("TOTPD",QPDYON,PDYON,PDYON,"B")
   ;
   I '$$LMAM D
   .D TR("MAM","",SMAM,"","B")
   .D TR("BEFORETAX","",PDYON-SMAM,"","B")
   ;
   S TOT=PDYON+ASR
   D TR("ASRORD",QASR,ASR,0)
   D TR("TOTSALES",QPDYON+QASR,TOT,"","B")
   D TR("TOTALINVOICESTX",QHBMAS,HBMAS,0,"")
   S TOTM=PDYON+HBMAS
   D TR("TOTM",QPDYON+QHBMAS,TOTM,0,"B")
  W "</table>",! 
  ;
  W "<p></p>",!
  ;
  D ^W4PCST("",1)
  D ^W4PCST("",1)
  D KAV
  ;
  D OPNTBL($$WD)
   W "<tr>" 
    W "<th>"_$$^%W1DICT("DISCANDDEL")_"</th>"
    W "<th>"_$$^%W1DICT("QUANT")_"</th>"
    W "<th>"_$$^%W1DICT("TOTAL")_"</th>"
    W "<th>%</th>"
   W "</tr>",!
   ;
   S TX=$$HBR^%L1FRM($$TV^%W1DICT($$^%W1LNG,"DISCANDDEL"),WD01)
   S TX=$$HBR^%L1FRM($$TV^%W1DICT($$^%W1LNG,"QUANT"),WD02)_DLM_TX
   S TX=$$HBR^%L1FRM($$TV^%W1DICT($$^%W1LNG,"TOTAL"),WD03-1)_" "_DLM_TX
   S TX="   %   "_DLM_TX
   D ^W4PCST(TX,1) 
   D KAV($L(TX))
   ;
   S TOTHNH=0
   S TOTHNH=$$RKV(SDISC,DT2)+$$RKV(SHNHP,DT2)+$$RKV(SOTH,DT2)+$$RKV(SBIT,DT2)+$$RKV(SZIC,DT2)
   D TR("DISCOUNTS",SDISCQ,$$RKV(SDISC,DT2),"%"_TOTHNH)
   D TR("DISCITTOT",SHNHPQ,$$RKV(SHNHP,DT2),"%"_TOTHNH)
   D TR("DISCOTH",SOTHQ,$$RKV(SOTH,DT2),"%"_TOTHNH)
   D TR("CANCELLATIONS",SBITQ,$$RKV(SBIT,DT2),"%"_TOTHNH)
   D TR("ZIC",SZICQ,$$RKV(SZIC,DT2),"%"_TOTHNH)
  W "</table>",!
  ;
  W "<p></p>",!  
  D ^W4PCST("",1)
  D ^W4PCST("",1)
  D KAV
  ;
  D OPNTBL($$WD)
   W "<tr>" 
    W "<th>"_$$^%W1DICT("STATISTIKA")_"</th>"
    W "<th>"_$$^%W1DICT("QUANT")_"</th>"
    W "<th>"_$$^%W1DICT("TOTAL")_"</th>"
    W "<th>%</th>"
    W "<th>"_$$^%W1DICT("AVRGORD")_"</th>"
   W "</tr>",!
   ;
   S TX=$$HBR^%L1FRM($$TV^%W1DICT($$^%W1LNG,"STATISTIKA"),WD11)
   S TX=$$HBR^%L1FRM($$TV^%W1DICT($$^%W1LNG,"QUANT"),WD12)_DLM_TX
   S TX=$$HBR^%L1FRM($$TV^%W1DICT($$^%W1LNG,"TOTAL"),WD13-1)_" "_DLM_TX
   S TX="  %  "_DLM_TX
   S TX=$$HBR^%L1FRM($$TV^%W1DICT($$^%W1LNG,"AVRGORD"),WD15)_DLM_TX
   D ^W4PCST(TX,1)
   D KAV($L(TX))
   ;
   S TOT=$$RKV(SDLV,DT2)+$$RKV(STAW,DT2)+$$RKV(SREST,DT2)
   D TR1("DELIVERY",DLVQ,$$RKV(SDLV,DT2),TOT,DT2)
   ;
   I DLVQ D
   .D TR1("SUPPLIEDTIME",DLVQ,SMIN,"","")
   ;
   D TR1("TAKEAWAYORDERS",TAWQ,$$RKV(STAW,DT2),TOT)
   D TR1("SITINLOCAL",RESTQ,$$RKV(SREST,DT2),TOT)
   S TOTQ=DLVQ+TAWQ+RESTQ
   D KAV(38)
   D TR1("TOTAL",TOTQ,$J(TOT,DR,DR),"","B")
   ;
  W "</table>",!
 W "</div>",!
 Q
 ;
 ;
KOT(DT1,DT2)
 N DAT1,DAT2,TX
 S DAT1=$ZD(DT1,"DD.MM.YY")
 S DAT2=$ZD(DT2,"DD.MM.YY")
 I DT1=DT2 D
 .W $$^%W1DICT("MANYREP2DAT",DAT1)
 .S TX=$$TV^%W1DICT($$^%W1LNG,"MANYREP2DAT",DAT1)
 I DT1'=DT2 D
 .W $$^%W1DICT("MANYREP2PERIOD",DAT1_"<>"_DAT2)
 .S TX=$$TV^%W1DICT($$^%W1LNG,"MANYREP2PERIOD",DAT1_"<>"_DAT2)
 ;
 D ^W4PCST(TX,1)
 ;;D KAV($L(TX))
 Q
 ;
SUMZ(DT1,DT2,IND) ;
 N GL
 N SUM S SUM=0
 N DT,DAT F DT=DT1:1:DT2 D
 .S DAT=$ZD(DT,"YYMMDD")
 .S GL=$$^W4GL("Z1")
 .
 .I '$D(@GL@(DAT)) D  Q
 ..D ^W4SUMZRO
 ..D ^W4SUM
 ..S GL=$$^W4GL("TOT")
 ..N VL S VL=$G(@GL@(DAT,IND,1))
 ..D SUMZVL(VL,DT,IND) 
 .
 .N N S N="" F  S N=$O(@GL@(DAT,N)) Q:N=""  D
 ..N VL S VL=$G(^(N,IND,1))
 ..D SUMZVL(VL,DT,IND) 
 ;
 Q SUM
 ;
 ; 
SUMZVL(VL,DT,IND) ;
 I $$LMAM,IND'["#" D  
 .N AHMAM S AHMAM=$$MAMD^W4L(DT)
 .S VL=$J(VL*100/(100+AHMAM),5,5)
 S SUM=SUM+VL
 Q
 ;
HB(DT1,DT2) ;
 N SUM,QN S SUM=0,QN=0
 N CODDOC 
 N GL S GL=$$^W4GL("KLIN") 
 ;
 F CODDOC="H","TZ" D
 .N N S N="" F  S N=$O(@GL@(CODDOC,N)) Q:N=""  D
 ..D ^W4HSBGET(N,CODDOC)
 ..N DAT S DAT=$G(W4HSB("TODATE"))
 ..N DT S DT=$$^%L1DC(DAT,3)
 ..I DT<DT1!(DT>DT2) Q
 ..S QN=QN+1
 ..N VL S VL=$S($$LMAM:$G(W4HSB("LMAM")),1:W4HSB("TOT")) 
 ..S SUM=SUM+VL
 ..S SUM(CODDOC)=$G(SUM(CODDOC))+VL
 Q SUM_"\"_QN
 ;
 ; 
TR(NM,QN,VL,VLP,PR) ;
 S QN=$G(QN)
 S VL=$G(VL)
 S VLP=$G(VLP)
 ;
 N TX S TX=""
 ;
 I NM'["<>" D
 .S TX=$$TV^%W1DICT($$^%W1LNG,NM)
 ;
 I NM["<>" D
 .S TX=$P(NM,"<>",2)
 .S NM=$P(NM,"<>")
 ; 
 S TX=$$HBR^%L1FRM(TX,WD01)
 ;
 W "<tr "
  I $G(PR)["B" W "style=""background-color:yellow; font-weight:bold"" "
 W ">" 
  W "<td "
  W ">" 
   D
   .I $E(NM)="!" W $E(NM,2,255) Q
   .W $$^%W1DICT(NM)
  W "</td>",!
  ;
  D TDLTR
   W $$STYLE(QN)
  W ">" 
   W QN
   S TX=$J(QN,WD02)_" "_TX
  W "</td>",!
  ;
  D TDLTR
   W $$STYLE(VL)
  W ">" 
   W $S(VL="":"&nbsp;",1:$J(VL,DR,DR))
   N VL1 S VL1=$S(VL="":"",1:$J(VL,DR,DR))
   S TX=$J(VL1,WD03)_" "_TX 
  W "</td>",!
  ;
  I $E($G(VLP))="%" D
  .N TOT S TOT=$E(VLP,2,20)  
  .I 'TOT S VLP="" Q
  .S VLP=$J(VL*100/TOT,DR,DR)
  ;
  D TDLTR
   W $$STYLE(VLP)
  W ">" 
   W $S(VLP="":"&nbsp;",1:$J(VLP,DR,DR))
   S TX=$J(VLP,WD04)_" "_TX
  W "</td>",!
 W "</tr>",!
 ;
 D ^W4PCST(TX,1)
 Q
 ;
 ;
TR1(NM,QN,VL,TOT,PR) ;
 S QN=$G(QN)
 S VL=$G(VL)
 ;
 N TX S TX=""
 ;
 I NM'["<>" D
 .S TX=$$TV^%W1DICT($$^%W1LNG,NM)
 ;
 I NM["<>" D
 .S TX=$P(NM,"<>",2)
 .S NM=$P(NM,"<>")
 ;
 S TX=$$HBR^%L1FRM(TX,WD11)
 ;
 W "<tr "
  I $G(PR)="B" W "style=""background-color:yellow; font-weight:bold"" "
  I NM="SUPPLIEDTIME" W "style=""color:brown"" "
 W ">" 
  W "<td "
  W ">" 
   D
   .I $E(NM)="!" W $E(NM,2,255) Q
   .W $$^%W1DICT(NM) 
  W "</td>",!
  ;
  D TDLTR
   W $$STYLE(QN)
  W ">" 
   N QN1 D
   .I NM="SUPPLIEDTIME" S QN1=" " Q
   .S QN1=QN W QN1
   S TX=$J(QN1,WD12)_" "_TX
  W "</td>",!
  ;
  D TDLTR
   W $$STYLE(VL)
  W ">" 
   N VL1
   D
   .I NM="SUPPLIEDTIME" S VL1=" " W VL1 Q
   .S VL1=$J(VL,DR,DR) W VL1
   S TX=$J(VL1,WD13,2)_" "_TX
  W "</td>",!
  ;
  D TDLTR W ">"
   D
   .N RKV
   .D
   ..I 'TOT S RKV=" " Q
   ..S RKV=$J(VL*100/TOT,DR,DR)
   .W RKV 
   .S TX=$J(RKV,WD14)_" "_TX
  W "</td>",!
  ;
  D TDLTR W ">"
   D
   .N RKV
   .I 'QN S RKV=" "
   .E  S RKV=$J(VL/QN,DR,DR)
   .W RKV
   .S TX=$J(RKV,WD15)_" "_TX
  W "</td>" 
  ;
  D ^W4PCST(TX,1)
 Q 
 ;
 ;
TDLTR ;
 W "<td dir=""LTR"" align=""right"" "
 Q
 ;
INIT ;
 D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))
 I +$G(MSD)=0 S MSD=$$GETP^%W1PRM("MSD")
 D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))
 D PUT^%W1PRM("CSRPRINT",1)
 Q
 ;
TBLMAM ; 
  N OK S OK=0
  ;;D PUT^%W1PRM("PCLMAM",+$G(%ARG("LMAM")))
  W "<table dir="""_$$^%W1DIR_""" border=""0"" style=""width:25%;text-align:center"" >",!
  W "<tr>"
   W "<td>"
    W $$^%W1DICT("AFTERTAX")_"&nbsp;&nbsp;"
    W "<input type=""radio"" name=""mam"" "_$S('$$LMAM:"checked=""checked"" ",1:"")_" onClick=""ClickMam('0')"" >"
   W "</td>"
   W "<td>"
    W $$^%W1DICT("BEFORETAX")_"&nbsp;&nbsp;"
    W "<input type=""radio"" name=""mam"" "_$S($$LMAM:"checked=""checked"" ",1:"")_" onClick=""ClickMam('1')"" >"
   W "</td>"
  W "</tr>",!
  W "</table>",!
 Q
 ;
 ;
LMAM() ;
 Q $G(%ARG("LMAM")) 
 ;
 ;
SUMMAM(DT1,DT2) ;
 N GL S GL=$$^W4GL("Z1")
 N SUM S SUM=0
 N IND
 ;
 N DT,DAT F DT=DT1:1:DT2 D
 .S DAT=$ZD(DT,"YYMMDD")
 .N N S N="" F  S N=$O(@GL@(DAT,N)) Q:N=""  D
 ..N IND S IND="" F  S IND=$O(@GL@(DAT,N,IND)) Q:IND=""  D
 ...I ",F,G,V,"'[(","_IND_",") Q
 ...N VL S VL=$G(^(IND,1))
 ...N AHMAM S AHMAM=$$MAMD^W4L(DT)
 ...S VL=$J(VL*AHMAM/(100+AHMAM),5,5)
 ...S SUM=SUM+VL
 Q SUM
 ;
RKV(VL,DT) ;
 I '$$LMAM Q $J(VL,DR,DR)
 N AHMAM S AHMAM=$$MAMD^W4L(DT)
 S VL=$J(VL*100/(100+AHMAM),5,5)
 Q $J(VL,DR,DR)
 ;
STYLE(VL) ;
 I VL<0 Q "style=""color:red"" "
 I +VL=0 Q "style=""color:grey"" "
 Q ""
 ;
OPNTBL(WD) ;
 W "<table width="""_WD_"%"" cellspacing=""0"" cellpadding=""4"" border=""1"" >",!
 Q
 ;
WD() ;
 Q 60
 ;
KAV(LN) ;
 N TX S TX=$TR($J("",39)," ","-")
 D ^W4PCST(TX,1)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

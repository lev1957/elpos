W4GAPZ(DT1,DT2) ; [ 25.11.26 14:24 ] [ 24.11.26 11:12 ] [ 09.11.26 10:43 ] 
 N (JB,%ARG,%REM,DT1,DT2)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $G(%ARG("SHOW"))=0 Q
 ;
 D SETIN
 ; 
 D OPEX ; --> FLCSV
 U FLCSV
 S ST=DAT2_","_$$HBR("jix`z cr")_","_DAT1_","_$$HBR("jix`zn")
 W ST,!
 S ST=$$HBR($$TV^%W1DICT($$^%W1LNG,"KINDREPORT"))
 S ST=$$HBR($$TV^%W1DICT($$^%W1LNG,"DATA_NAME"))_","_ST
 S ST=$$HBR($$TV^%W1DICT($$^%W1LNG,"ACTIONSNUMBER"))_","_ST
 S ST=$$HBR($$TV^%W1DICT($$^%W1LNG,"SUM"))_","_ST
 W ST,!
 U $P
 ; 
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
  ; 
  D
  .I $G(%ARG("BACK")) D
  ..S W4BCK("SZ")=12
  ..D ^W4BCK
  .
  .S FLCSVWEB=$$WEB^W3MAIN_$P(FLCSV,"/jsp/",2)
  .W "<div dir="""_$$^%W1DIR_""" id=""divex"" style=""display:none"" >",!
  . W "<a href="""_FLCSVWEB_"""><img src=""w3excel.png"" > "_FLCSVWEB_"</a>",!
  .W "</div>",! 
  .
  .W "<br><br>",!
  ; ---------------------------- MANY REPORT PER PAYMENT KINDS
   S REP="MANYREP"
   D MANYREP
   ;
   W "<p></p>",!
   D PCST("")
   D PCST("")
   ;
   ;------------------------- MANY REPORT PER AUTHORITIES 
   D REP2MAS
  ;
  W "<p></p>",!
  D PCST("")
  D PCST("")
  D KAV
  ;
  ; -------------------------- DISCOUNTS AMD CANCELATIONS 
  D DISCCNCREP
  ;
  W "<p></p>",!  
  D PCST("")
  D PCST("")
  D KAV
  ;
  ; ------------------------- STATISTIKA DLV,TAKEAWAY, IN LOCAL
  D STATREP
 ;
  W "<p></p>",!  
  D PCST("")
  D PCST("")
  ;
  D MKRREP
  ;
  W "<p></p>",!  
  D PCST("")
  D PCST("")
  ;
  ; ------------------- STATISTIKA CAJ PER SITES
  ;
  D CAJMKRREP
  ;
  W "<p></p>",!  
  D PCST("")
  D PCST("")
  ;
  D GFCREP
  ;
  W "<p></p>",!  
  D PCST("")
  D PCST("")
  ;
  D ASRREP
  ;
  W "<p></p>",!  
  D PCST("")
  D PCST("")
  D
  .W "<br><br>",!
  .S W4BCK("SZ")=12
  .D ^W4BCK
  W "</div>",!
  ;
  C FLCSV
  ;
  N PRMS S PRM="GAPZ;"_$ZD(DT1,"DD.MM.YY")_";"_$ZD(DT2,"DD.MM.YY")
  N PROG S PROG="PRINT1^W4TELREP("""_PRM_""")"
  ;;D PUT^%W1PRM("CSRPRINT",PROG)
  D PUT^%W1PRM("CSRPRINT","S1PC^W4TELREP")
 Q
 ;
 ;
KOT(DT1,DT2,KOT1,KOT2)
 N DAT1,DAT2,TX
 S DAT1=$ZD(DT1,"DD.MM.YY")
 S DAT2=$ZD(DT2,"DD.MM.YY")
 I DT1=DT2 D
 .W $$^%W1DICT(KOT1,DAT1)
 .S TX=$$TV^%W1DICT($$^%W1LNG,KOT1,DAT1)
 I DT1'=DT2 D
 .W $$^%W1DICT(KOT2,DAT1_"<>"_DAT2)
 .S TX=$$TV^%W1DICT($$^%W1LNG,KOT2,DAT1_"<>"_DAT2)
 ;
 D PCST(TX)
 ;;D KAV($L(TX))
 Q
 ;
 ;
SUMZ(DT1,DT2,IND) ;
 N (JB,%ARG,DT1,DT2,IND)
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
 ;;I $$LMAM,IND'["#" D  
 ;;.N AHMAM S AHMAM=$$MAMD^W4L(DT)
 ;;.S VL=$J(VL*100/(100+AHMAM),5,5)
 S SUM=SUM+VL
 Q
 ;
HB(DT1,DT2) ;
 N SUM,QN,SMAM S SUM=0,QN=0,SMAM=0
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
 ..;;N KF S KF=1 I CODDOC="TZ" S KF=-1
 ..N VL S VL=$S($$LMAM:$G(W4HSB("LMAM")),1:W4HSB("TOT")) 
 ..S SMAM=SMAM+$G(W4HSB("MAM"))
 ..S SUM=SUM+VL
 ..S SUM(CODDOC)=$G(SUM(CODDOC))+VL
 Q SUM_"\"_QN_"\"_SMAM
 ;
 ; 
TR(NM,QN,VL,VLP,PR) ;
 S QN=$G(QN)
 S VL=$G(VL)
 S VLP=$G(VLP)
 D STEX(REP,NM,QN,VL)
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
  I $G(PR)'="-" D
  .D TDLTR
  . W $$STYLE(QN)
  .W ">" 
  . W QN
  . S TX=$J(QN,WD02)_" "_TX
  .W "</td>",!
  ;
  S VL=$$RKV(VL)
  S VLP=$$RKV(VLP)
  ;
  D TDLTR
   W $$STYLE(VL)
  W ">" 
   W $S(VL="":"&nbsp;",1:$J(VL,DR,DR))
   N VL1 S VL1=$S(VL="":"",1:$J(VL,DR,DR))
   S TX=$J(VL1,WD03)_" "_TX 
  W "</td>",!
  ;
  I $G(PR)'="-" D
  .I $E($G(VLP))="%" D
  ..N TOT S TOT=$E(VLP,2,20)  
  ..I 'TOT S VLP="" Q
  ..S VLP=$J(VL*100/TOT,DR,DR)
  .;
  .D TDLTR
  . W $$STYLE(VLP)
  .W ">" 
  . W $S(VLP="":"&nbsp;",1:$J(VLP,DR,DR))
  . S TX=$J(VLP,WD04)_" "_TX
  .W "</td>",!
 W "</tr>",!
 ;
 D PCST(TX)
 Q
 ;
 ;
TR1(NM,QN,VL,TOT,PR) ;
 S QN=$G(QN)
 S VL=$G(VL)
 D STEX(REP,NM,QN,VL)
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
  W "</tr>",!
  ;
  D PCST(TX)
 Q 
 ;
 ;
TDLTR ;
 W "<td dir=""LTR"" align=""right"" "
 Q
 ;
INIT ;
 D ^%W1ARG,^W4IN S DTZ=$S($$GET^%W1PRM("W4LKH"):+$H,1:P1DZ)
 I '$G(MEDAT) S MEDAT=DTZ
 I '$G(ADDAT) S ADDAT=DTZ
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
SUMMAM(DT1,DT2,LST) ;
 N GL S GL=$$^W4GL("Z1")
 N SUM S SUM=0
 N IND
 ;
 N DT,DAT F DT=DT1:1:DT2 D
 .S DAT=$ZD(DT,"YYMMDD")
 .N N S N="" F  S N=$O(@GL@(DAT,N)) Q:N=""  D
 ..N IND S IND="" F  S IND=$O(@GL@(DAT,N,IND)) Q:IND=""  D
 ...I ","_LST_","'[(","_IND_",") Q
 ...N VL S VL=$G(^(IND,1))
 ...N AHMAM S AHMAM=$$MAMD^W4L(DT)
 ...S VL=$J(VL*AHMAM/(100+AHMAM),5,5)
 ...S SUM=SUM+VL
 Q SUM
 ;
RKV(VL,DT) ;
 I '$G(DT) S DT=$G(DT2)
 I '$G(DR) S DR=2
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
 D PCST(TX)
 Q
 ;
PCST(TX) 
 N SM1 S SM1=0 
 D ^W4PCST($G(TX),1)
 Q 
 ;
 ;
SETIN ;
 D ^%L1TS
 S GLS=$$^W4MAIN("TMPS111") K @GLS
 S DLM="|",DR=1
 ;
 S DT1=$$^%L1DC(DT1,3)
 S DT2=$$^%L1DC(DT2,3)
 S DAT1=$ZD(DT1,"DD.MM.YY")
 S DAT2=$ZD(DT2,"DD.MM.YY")
 ;
 S WD01=14,WD02=5,WD03=9,WD04=9
 S WD11=12,WD12=5,WD13=7,WD14=5,WD15=6
 ;
 S OPN=0
 I DT2'<$$^W4DZ S OPN=1
 D SCOMP^W4TOT(DT1,DT2,OPN) ; --> VKIOSK,WOLT,TB,GUDIS,CIB,HNS,HNP,OTH,BIT,QNMSL,QNMSD
 S SDLV=SDLV-STAW
 ;
 S MZ=$$SUMZ(DT1,DT2,"F")
 S QMZ=$$SUMZ(DT1,DT2,"F#")
 S CHK=$$SUMZ(DT1,DT2,"GO")
 S QCHK=$$SUMZ(DT1,DT2,"GO#")
 S MVB=$$SUMZ(DT1,DT2,"GB")
 S QMVB=$$SUMZ(DT1,DT2,"GB#")
 ;
 S (QHUZ,SHUZ,KK,QKK)=0
 F I=1,2,3,4,6,7,9 D
 .S @("JV"_I)=$$SUMZ(DT1,DT2,"JV"_I)
 .S @("JQV"_I)=$$SUMZ(DT1,DT2,"#JV"_I)
 .S SHUZ=SHUZ+$G(@("JV"_I))
 .S QHUZ=QHUZ+$G(@("JQV"_I))
 ; 
 S ISR=$$SUMZ(DT1,DT2,"V1")-JV1
 S QISR=$$SUMZ(DT1,DT2,"V1#")-JQV1
 S VIZ=$$SUMZ(DT1,DT2,"V2")-JV2
 S QVIZ=$$SUMZ(DT1,DT2,"V2#")-JQV2
 S DNR=$$SUMZ(DT1,DT2,"V3")-JV3
 S QDNR=$$SUMZ(DT1,DT2,"V3#")-JQV3
 S AEX=$$SUMZ(DT1,DT2,"V4")-JV4
 S QAEX=$$SUMZ(DT1,DT2,"V4#")-JQV4
 S LEUM=$$SUMZ(DT1,DT2,"V6")-JV6
 S QLEUM=$$SUMZ(DT1,DT2,"V6#")-JQV6
 ;
 S ASR=$$SUMZ(DT1,DT2,"H")
 S QASR=$$SUMZ(DT1,DT2,"H#")
 S QTIP=$$SUMZ(DT1,DT2,"T#")
 S TIP=$$SUMZ(DT1,DT2,"T")
 ; 
 S HBTAX=$$HB(DT1,DT2)
 S QHBTAX=$P(HBTAX,"\",2),HBTAX=+HBTAX 
 Q
 ;
 ;
MANYREP ; 
  W "<p style=""font-weight:bold"" >" 
   S TX=$$TV^%W1DICT($$^%W1LNG,"ISSUEREPTIME",$ZD($H,"DD.MM.YY  24-60"))
   D PCST(TX)
   D KOT(DT1,DT2,"MANYREP2DAT","MANYREP2PERIOD")
  W "</p>",!
  ;
  D TBLMAM
  ;
  I $$LMAM D
  .S TX=$$TV^%W1DICT($$^%W1LNG,"DATABEFORETAX")
  .D PCST(TX)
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
   ;
   D KAV($L(TX))
   D PCST(TX)
   D KAV($L(TX))
   ;
   S REP="MANYREP"
   D TR("CASH",QMZ,MZ,MZ)
   D TR("CHECK",QCHK,CHK,CHK)
   D TR("MVBANK",QMVB,MVB,MVB)
   D TR("ISR",QISR,ISR,ISR)
   D TR("VISA",QVIZ,VIZ,VIZ)
   D TR("DINERS",QDNR,DNR,DNR)
   D TR("AEX",QAEX,AEX,AEX)
   D TR("LEUMI",QLEUM,LEUM,LEUM)
   D TR("KK",QKK,KK,KK)
   D TR("HUZ",QHUZ,SHUZ,SHUZ)
   D TR("GIFTCARD",SGFCQ,SGFC,SGFC)
   D TR("TIP",QTIP,TIP,0)
   ;
   S SMAM=$$SUMMAM(DT1,DT2,"F,G,V,H")
   S SMAMP=$$SUMMAM(DT1,DT2,"F,G,V")
   S PDYON=MZ+CHK+MVB+ISR+VIZ+DNR+AEX+LEUM+KK+SHUZ+SGFC
   S QPDYON=QMZ+QCHK+QMVB+QISR+QVIZ+QDNR+QAEX+QLEUM+QKK+QHUZ+SGFCQ+QTIP
   ;
   S TOT=PDYON+ASR
   D TR("ASRORD",QASR,ASR,0)
   ;
   D KAV
   ;
   D TR("TOTSALES",QPDYON+QASR,TOT,PDYON,"B")
   ;
   I '$$LMAM D
   .D TR("MAM","",SMAM,SMAMP,"B")
   .D TR("BEFORETAX","",TOT-SMAM,PDYON-SMAMP,"B")
   ;
   W "</table>",! 
 Q
 ;
 ;
REP2MAS ;
   S REP="REP2MAS"
   D KOT(DT1,DT2,"REPAUTHOR2DAT","REPAUTHOR2PERIOD")
   D KAV
   ;
   D OPNTBL($$WD)
   W "<tr>" 
    W "<th>"_$$^%W1DICT("PROFITKIND")_"</th>"
    W "<th>"_$$^%W1DICT("TOTAL")_"</th>"
    ;
    S TX=$$HBR^%L1FRM($$TV^%W1DICT($$^%W1LNG,"PROFITKIND"),WD01)
    S TX=$$HBR^%L1FRM($$TV^%W1DICT($$^%W1LNG,"TOTAL"),WD03-1)_" "_DLM_TX
    D PCST(TX)
    D KAV
    ;
    D TR("PDYON",QPDYON,PDYON,"","-")
    D TR("TOTALINVOICESTX",QHBTAX,HBTAX,0,"-")
    S TOTM=PDYON+HBTAX
    D TR("TOTM",QPDYON+QHBTAX,TOTM,0,"-")
    ;
    S HBMAM=$P($$HB(DT1,DT2),"\",3)
    S SMAM=$$SUMMAM(DT1,DT2,"F,G,V")+HBMAM
    I '$$LMAM D
    .D TR("MAM","",SMAM,"","-")
    .D TR("BEFORETAX","",TOTM-SMAM,"","-")
   ;
  W "</table>",! 
 Q
 ;
 ;
DISCCNCREP ;
  S REP="DISCCNCREP"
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
   D PCST(TX) 
   D KAV($L(TX))
   ;
   S TOTHNH=0
   S TOTHNH=$$RKV(SDISC,DT2)+$$RKV(SHNHP,DT2)+$$RKV(SOTH,DT2)+$$RKV(SBIT,DT2)+$$RKV(SZIC,DT2)
   D TR("DISCOUNTS",SDISCQ,SDISC,"%"_TOTHNH)
   D TR("DISCITTOT",SHNHPQ,SHNHP,"%"_TOTHNH)
   D TR("DISCOTH",SOTHQ,SOTH,"%"_TOTHNH)
   D TR("CANCELLATIONS",SBITQ,SBIT,"%"_TOTHNH)
   D TR("ZIC",SZICQ,SZIC,"%"_TOTHNH)
  W "</table>",!
 Q
 ;
 ;
STATREP ;
  S REP="STATREP"
  ; ------------------------- STATISTIKA DLV,TAKEAWAY, IN LOCAL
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
   D PCST(TX)
   D KAV($L(TX))
   ;
   S TOT=$$RKV(SDLV,DT2)+$$RKV(STAW,DT2)+$$RKV(SREST,DT2)+$$RKV(SCPN,DT2)
   D TR1("DELIVERY",DLVQ-TAWQ,$$RKV(SDLV,DT2),TOT,DT2)
   ;
   I DLVQ D
   .D TR1("SUPPLIEDTIME",DLVQ,SMIN,"","")
   ;
   D
   .I $$PAPJ^W4PRM D  Q
   ..D TR1("TAKEAWAYORDERS",TAWQ-QWOLT-QHAT,$$RKV(STAW-SWOLT-SHAT,DT2),TOT)
   ..D TR1("TAWOUTORDERS",QWOLT+QHAT,$$RKV(SWOLT+SHAT,DT2),TOT)
   ..D TR1("COUPONS",QCPN,$$RKV(SCPN,DT2),TOT)
   .
   .D TR1("TAKEAWAYORDERS",TAWQ,$$RKV(STAW,DT2),TOT)
   ;
   D TR1("SITINLOCAL",RESTQ,$$RKV(SREST,DT2),TOT)
   S TOTQ=DLVQ+TAWQ+RESTQ+QCPN
   ;
   D KAV(38)
   D TR1("TOTAL",TOTQ,$J(TOT,DR,DR),"","B")
   W "</table>",!
 Q
 ;
 ;
MKRREP ;
 S REP="MKRREP"
  D KOT(DT1,DT2,"SITEREP2DAT","SITEREP2PERIOD")
  D KAV
  ;
  ; ------------------------ STATISTIKA PER SITES
  D OPNTBL($$WD)
   W "<tr>" 
    W "<th>"_$$^%W1DICT("SITE")_"</th>"
    W "<th>"_$$^%W1DICT("QUANT")_"</th>"
    W "<th>"_$$^%W1DICT("TOTAL")_"</th>"
    W "<th>%</th>"
    W "<th>"_$$^%W1DICT("AVRGORD")_"</th>"
   W "</tr>",!
    N TOTSITE,TOTQSITE S TOTSITE=0,TOTQSITE=0
    N N S N="" F  S N=$O(SMKR(N)) Q:N=""  D
    .S TOTSITE=TOTSITE+$G(SMKR(N))
    .S TOTQSITE=TOTQSITE+$G(MKRQN(N))
    ;
    S TOTSITE=TOTSITE+SREST
    S TOTQSITE=TOTQSITE+RESTQ
    ;
    N N S N="" F  S N=$O(SMKR(N)) Q:N=""  D
    .S NM0=$G(@$$^W4GL("W3MKR")@(N))
    .S NM=$$H2U^%L1FRM(NM0)
    .I NM="" S NM="*** "_N,NM0=NM
    .D TR1("!"_NM_"<>"_NM0,$G(MKRQN(N)),$$RKV($G(SMKR(N)),DT2),$$RKV(TOTSITE,DT2))
    ; 
    D TR1("SITINLOCAL",RESTQ,$$RKV(SREST,DT2),$$RKV(TOTSITE,DT2))
   ;
   D KAV
   D TR1("TOTAL<>",TOTQSITE,$$RKV(TOTSITE,DT2),$$RKV(TOTSITE,DT2),"B")
  W "</table>",!
 Q
 ;
 ;
CAJMKRREP ;
  S REP="CAJMKRREP"
  D KOT(DT1,DT2,"CAJREP2DAT","CAJREP2PERIOD")
  D KAV
  ; 
  D OPNTBL($$WD)
   W "<tr>" 
    W "<th>"_$$^%W1DICT("SITE")_"</th>"
    W "<th>"_$$^%W1DICT("QUANT")_"</th>"
    W "<th>"_$$^%W1DICT("TOTAL")_"</th>"
    W "<th>%</th>"
    W "<th>"_$$^%W1DICT("AVRGORD")_"</th>"
   W "</tr>",!
    N TOTCAJ,TOTQCAJ S TOTCAJ=SPAIDCA,TOTQCAJ=QPAIDCA
    N N S N="" F  S N=$O(SMKR(N)) Q:N=""  D
    .S TOTCAJ=TOTCAJ+$G(SMKR(N,"CAJ"))
    .S TOTQCAJ=TOTQCAJ+$G(MKRQN(N,"CAJ"))
    ;
    D TR1("SKIOSKCA",QPAIDCA,$$RKV(SPAIDCA,DT2),$$RKV(TOTCAJ,DT2))
    ;
    N N S N="" F  S N=$O(SMKR(N)) Q:N=""  D
    .S NM0=$G(@$$^W4GL("W3MKR")@(N))
    .S NM=$$H2U^%L1FRM(NM0)
    .I NM="" S NM="*** "_N,NM0=NM
    .D TR1("!"_NM_"<>"_NM0,$G(MKRQN(N,"CAJ")),$$RKV($G(SMKR(N,"CAJ")),DT2),$$RKV(TOTCAJ,DT2))
   W "</tr>",!
   ;
   D KAV
   D TR1("TOTAL<>",TOTQCAJ,$$RKV(TOTCAJ,DT2),$$RKV(TOTCAJ,DT2),"B")
   ;
  W "</table>",!
  Q
 ;
 ;
GFCREP ;
 N TOTGFC,TOTGFCQ,REP
 S (TOTGFC,TOTGFCQ)=0
 S REP="GFCREP"
  D KOT(DT1,DT2,"GIFTCARDREP","GIFTCARDREPORT")
  D KAV
  D OPNTBL($$WD)
   W "<tr>" 
    W "<th>"_$$^%W1DICT("GIFTCOMP")_"</th>"
    W "<th>"_$$^%W1DICT("QUANT")_"</th>"
    W "<th>"_$$^%W1DICT("TOTAL")_"</th>"
    W "<th>%</th>"
    W "<th>"_$$^%W1DICT("AVRGORD")_"</th>"
   W "</tr>",!
   ;
   N N,N1 S N="" F  S N=$O(SGFC(N)) Q:N=""  D
   .S TOTGFC=TOTGFC+$G(SGFC(N))
   .S TOTGFCQ=TOTGFCQ+$G(SGFCQ(N))
   ;
   N N S N="" F  S N=$O(SGFC(N)) Q:N=""  D
   .N NM0,NM S NM0=$G(@$$^W4GL("W4SLK")@(N))
   .S NM=$$H2U^%L1FRM(NM0)
   .I NM="" S NM="*** "_N,NM0=NM
   .D TR1(NM0,$G(SGFCQ(N)),$$RKV($G(SGFC(N)),DT2),$$RKV(TOTGFC,DT2))
   ;
   D KAV
   D TR1("TOTAL<>",TOTGFCQ,$$RKV(TOTGFC,DT2),$$RKV(TOTGFC,DT2),"B")
  W "</table>",!
  Q 
  ;
  ;
ASRREP ;
  S REP="ASRREP"
  ; ------------------------ DOCH LAKOHOT HAKAFA
  D KOT(DT1,DT2,"CUSTREP2DAT","CUSTREP2PERIOD")
  D KAV
  D OPNTBL($$WD)
   W "<tr>" 
    W "<th>"_$$^%W1DICT("CUSTOMER")_"</th>"
    W "<th>"_$$^%W1DICT("QUANT")_"</th>"
    W "<th>"_$$^%W1DICT("TOTAL")_"</th>"
    W "<th>%</th>"
    W "<th>"_$$^%W1DICT("AVRGORD")_"</th>"
   W "</tr>",!
    ;
    N TOTLK,TOTQLK S TOTLK=0,TOTQLK=0
    N N,N1 S N="" F  S N=$O(SASR(N)) Q:N=""  D
    .S N1="" F  S N1=$O(SASR(N,N1)) Q:N1=""  D 
    ..S TOTLK=TOTLK+$G(SASR(N,N1))
    ..S TOTQLK=TOTQLK+$G(SASR(N,N1,"Q"))
    ;
    N N S N="" F  S N=$O(SASR(N)) Q:N=""  D
    .S N1="" F  S N1=$O(SASR(N,N1)) Q:N1=""  D 
    ..S NM0=$$LKH^W4L(N1)
    ..S NM=$$H2U^%L1FRM(NM0)
    ..I NM="" S NM="*** "_N,NM0=NM
    ..D TR1("!"_NM_"<>"_NM0,$G(SASR(N,N1,"Q")),$$RKV($G(SASR(N,N1)),DT2),$$RKV(TOTLK,DT2))
   W "</tr>",!
   D KAV
   D TR1("TOTAL<>",TOTQLK,$$RKV(TOTLK,DT2),$$RKV(TOTLK,DT2),"B")
  W "</table>",!
 Q  ;
 ;
OPEX ;
 N FMT,FL
 S FMT="csv"
 S FL=$$FL^%W1FREPX("W4GAPZ",FMT)
 S FLCSV=FL_"."_FMT
 C FLCSV:(DELETE)
 zsy "rm -f "_FLCSV
 D OPEN^%W1FREPX(FLCSV)
 Q
 ;
STEX(REP,NM,QN,VL)
 N TX,REP1,ST,DLM 
 S DLM=","
 S REP1=$$TV^%W1DICT($$^%W1LNG,REP)
 ; 
 I NM'["<>" D
 .S TX=$$TV^%W1DICT($$^%W1LNG,NM)
 ;
 I NM["<>" D
 .S TX=$P(NM,"<>",2)
 .S NM=$P(NM,"<>")
 ; 
 S REP1=$$HBR(REP1)
 S TX=$$HBR(TX)
 ;
 ;;S ST=REP1_DLM_TX_DLM_QN_DLM_$J(VL,2,2)
 S ST=$J(VL,2,2)_DLM_QN_DLM_TX_DLM_REP1
 U FLCSV W ST,! U $P
 Q 
 ;
 ; 
HBR(TX) ; 
 Q $$^%W1D2U(TX)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

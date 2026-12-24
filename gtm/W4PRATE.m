W4PRATE ; [ 08.10.21 07:25 ] [ 09.10.18 12:33 ] [ 17.03.13 13:14 ] 
 ;--- INPUT - MEDAT,ADDAT
 ;
 ;           ASONLY = 1 (KOLEL HAZMANOT , 2 -HESB & LAK BILVAD )
 ;           PRATI - ONE CUSTOMER ONLY
 N (JB,%ARG,%REM)
 ;
 I '$G(%ARG("MEDAT")),'$G(%ARG("ADDAT")) D ASK^W4DCASH Q
 ;
 W "<div id=""divbut"">"
 W "<br />",!
 W "<table dir="""_$$^%W1DIR_""" width=""50%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W " <td>"
    D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:green",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
    D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W " </td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 ;
 D FRM
 D PC
 Q
 ;
FRM ;
 S PRTN=$$^%W1JB
 S DAT1=$$^%L1DC(%ARG("MEDAT"),2)
 S DAT2=$$^%L1DC(%ARG("ADDAT"),2)
 ;
 N JB S JB=$E(PRTN,3,20)
 S DT1=$$^%L1DC(DAT1,4)
 S DT2=$$^%L1DC(DAT2,4)
 ;
 D KLFKP
 D TEMPL
 D ^%W1PCVRM K @VRM
 ;
 S SHS=0,FIN=0
 S SUMH=0,SUMZ=0 K STRINGP
 ;
 K @TEMPL
 ;
 S SUMH=0,SUMZ=0,SHZ=0,ITRA=0,SMAM=0,SMAML=0,SMAMS=0
 S NNN="" F  S NNN=$O(@$$^W4GL("KLF")@(NNN)) Q:NNN=""  I NNN'="PC" S STRING=NNN D
 .S DAT0=$$^%L1DC(DAT1,"2-1")
 .S DAT=$$CR^W4DTL(DAT0)
 .F  S DAT=$O(@KLFKP@(DAT)) Q:DAT=""  S DT=$$DT^W4DTL(DAT) I DT'<DT1,DT'>DT2 D
 ..S DOC="" F  S DOC=$O(@KLFKP@(DAT,DOC)) Q:DOC=""  D
 ...;
 ...I DOC'="H",DOC'="TZ" Q
 ...;
 ...S NUMBER="" F  S NUMBER=$O(@KLFKP@(DAT,DOC,NUMBER)) Q:NUMBER=""  D  I $D(M) D SETST(DAT,STRING,.M)
 ....K M
 ....S STR=$G(^(NUMBER))
 ....S M("ZHUT")=$P(STR,"\",1)
 ....S M("HOVA")=$P(STR,"\",2)
 ....I +M("HOVA")=+M("ZHUT"),DOC'="H",DOC'="TZ" K M Q
 ....S M("SUMH")=$S(M("HOVA"):M("HOVA"),M("ZHUT"):M("ZHUT"),1:$P(STR,"\",3))
 ....S M("TRH")=$$^%L1DC(DAT,1)
 ....S M("SUGTD")=$S(DOC="H":$$SUGHB(NUMBER),DOC="TZ":$$SUGHBZ(NUMBER),1:"")
 ....S M("NOMTD")=$P(NUMBER,"-",1,2)
 ....I DOC="H",M("SUMH") S M("HOVA")=$J(M("SUMH"),2,2)
 ....I DOC="TZ",M("SUMH") S M("HOVA")=$J(-M("SUMH"),2,2)
 ....S M("ZHUT")=""
 ....D ^W4HSBGET(NUMBER,DOC)
 ....S SMAM=SMAM+$G(W4HSB("MAM"))
 ....S SMAML=SMAML+$G(W4HSB("MAM"))
 ...Q
 ..Q
 .Q
 ;
 S W4INP=$$^W4GL("W4INP")
 ;
 F VD="IHB","IHBZ" D
 .S SPK="" F  S SPK=$O(@W4INP@(SPK)) Q:SPK=""  D
 ..S NOMTD="" F  S NOMTD=$O(@W4INP@(SPK,VD,NOMTD)) Q:NOMTD=""  D
 ...N M
 ...D ^W4HSBGET(NOMTD,VD,SPK)
 ...I $G(W4HSB("DT"))<DT1!($G(W4HSB("DT"))>DT2) Q
 ...S M("SUMH")=$G(W4HSB("TOT"))
 ...;;I VD="IHBZ" S M("SUMH")=-W4HSB("TOT")
 ...S M("ZHUT")=M("SUMH")
 ...S M("SUGTD")=$S(VD="IHB":15,1:16)
 ...S M("NOMTD")=NOMTD
 ...D SETST(W4HSB("DT"),SPK,.M)
 ...S SMAM=SMAM-$G(W4HSB("MAM"))
 ...S SMAMS=SMAMS+$G(W4HSB("MAM"))
 ;
 Q
 ;
PC ;
 W "<div align=""center"">",!
 S IL=0,PG=1,RSIZE=33,SHLN=0,SSHLN=0
 ;
 D KOT
 ;
 S (SHOV,SZHUT,ITRA)=0
 F DT=DT1:1:DT2 D
 .S ORG="" F  S ORG=$O(@VRM@(DT,ORG)) Q:ORG=""  D
 ..S SUGTD="" F  S SUGTD=$O(@VRM@(DT,ORG,SUGTD)) Q:SUGTD=""  D
 ...S NOMTD="" F  S NOMTD=$O(@VRM@(DT,ORG,SUGTD,NOMTD)) Q:NOMTD=""  D
 ....N A S A=$G(^(NOMTD)) Q:A=""
 ....S SHLN=SHLN+1,SSHLN=SSHLN+1
 ....I SHLN>RSIZE D PAGEBREAK
 ....S PRM=ORG_"n"_SUGTD_"n"_NOMTD
 ....W "<tr onClick=""OnClickTr('"_PRM_"')"""
 ....W " style=""cursor:pointer"
 ....W """"
 ....W " >"
 ....W " <td align=""center"">"_$$^%L1DC(DT,1)_"</td>"
 ....W " <td style=""color:"_$$COLOR(SUGTD)_""">&nbsp;"
 .... W $$H2U^%L1FRM($$NAMEDOC(SUGTD))
 ....W "</td>"
 ....W "<td style=""color:"_$$COLOR(SUGTD)_""">"_$$NAMEORG(ORG,SUGTD)_"</td>"
 ....W "<td "
 ....W " style=""color:"_$$COLOR(SUGTD)
 ....I PRM=$$GET^%W1PRM("DLKPCUR") W ";border:solid 2px brown"
 ....W """ >&nbsp;"_NOMTD_"</td>"
 ....S SUMH=$P(A,"\") I SUGTD=6!(SUGTD=7) S SUMH=-SUMH
 ....;;D RKV(SUMH,$S(SUGTD=6!(SUGTD=7):"red",1:""),$S(SUGTD=0:1,1:"")) ;- SHUM BE TEUDA
 ....S HOV=$P(A,"\",2)
 ....D RKV(HOV,"darkblue") S SHOV=SHOV+HOV
 ....S ZHUT=$P(A,"\",3)
 ....D RKV(ZHUT,"darkred") S SZHUT=SZHUT+ZHUT
 ....S ITRA=ITRA+HOV-ZHUT
 ....D RKV(ITRA,"black")
 ....W "</tr>",!
 ;
 ;---------------------- ITOGO -------
 W "<tr style=""background-color:yellow;font-weight:bold"">"
 W " <td>&nbsp;</td>"
 W " <td>&nbsp;</td>"
 W " <td>&nbsp;</td>"
 W " <td>"_$$^%W1DICT("TOTAL")_"</td>"
 D RKV(SHOV,"darkblue",1)
 D RKV(SZHUT,"darkred",1)
 D RKV(ITRA,"black",1)
 W "</tr>",!
 ;
 W "<tr style=""background-color:yellow;font-weight:bold"">"
 W " <td>&nbsp;</td>"
 W " <td>&nbsp;</td>"
 W " <td>&nbsp;</td>"
 W " <td>"_$$^%W1DICT("TAX")_"</td>"
 D RKV(SMAML,"darkblue",1)
 D RKV(SMAMS,"darkred",1)
 I SMAM>0 D
 .D RKV(SMAM,"black",1)
 I SMAM'>0 D
 .W " <td>&nbsp;</td>"
 W "</tr>",!
 ;
 I 'SSHLN D
 .W "<script>",!
 .W " MsgA('NODATA!')",!
 .W " Back()",!
 .W "</script>",!
 ;
 W "</table>",!
 W "</div>",!
 ;K @VRM
 Q
 ;
TEMPL S TEMPL=$$^W4MAIN("TEMPL")
 Q
KLFKP S KLFKP=$$^W4GL("KLF")_"(STRING,""KP"")"
 Q
 ;
 ;
HB(STRING,DATKP) ;
 N OK,NUMBER,DOC S OK=0
 F  S DATKP=$O(@KLFKP@(DATKP)) Q:DATKP=""  D  Q:OK
 .S DOC="" F  S DOC=$O(@KLFKP@(DATKP,DOC)) Q:DOC=""  D  Q:OK
 ..S NUMBER="" F  S NUMBER=$O(@KLFKP@(DATKP,DOC,NUMBER)) Q:NUMBER=""  D  Q:$D(OK)
 ...I DOC="H",$D(@$$^W4GL("P1LHB")@(STRING,NUMBER)) S OK=1 Q
 Q OK
 ;
SETST(DAT,STRING,M) ;
 N DT I DAT?10N.N S DT=$$DT^W4DTL(DAT)
 I DAT?5N S DT=DAT
 N IND1,IND2,IND3
 S IND2=$G(M("SUGTD")) I IND2="" S IND2="-"
 S IND3=$G(M("NOMTD")) I IND3="" S IND3="-"
 S @VRM@(DT,STRING,IND2,IND3)=$G(M("SUMH"))_"\"_$G(M("HOVA"))_"\"_$G(M("ZHUT"))
 Q
 ;
NOLKHR(LKH) ;
 I $G(@$$^W4GL("P1EZL")@(LKH)) Q 1
 Q 0
 ;
NAMEDOC(SUGTD) ;
 N SUGTD1
 S SUGTD1=""
 I SUGTD=2 Q $$^%W1DICT("INVOICE2CUST")
 I SUGTD=4 Q $$^%W1DICT("INVOICE2CUST")
 I SUGTD=5 Q $$^%W1DICT("INVOICE2CUST")
 I SUGTD=6 Q $$^%W1DICT("DEBINVOICE2CUST")
 I SUGTD=7  Q $$^%W1DICT("DEBINVOICE2CUST")
 I SUGTD=15  Q $$^%W1DICT("SUPPLINVOICE")
 I SUGTD=16  Q $$^%W1DICT("SUPPLDEBINVOICE")
 I SUGTD=17  Q $$^%W1DICT("PAYMENT")
 Q SUGTD1
 ;
PAGEBREAK ;
 W "</table>",!
 W "<p style=""page-break-before:always"">",!
 S PG=PG+1
 D KOT
 S SHLN=0
 Q
 ;
KOT ;
 W "<table dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(12)_""" width=""80%"">"
 W " <tr>"
 W "  <td >"_$$^%W1DICT("MEDATE")_"</td>",!
 W "  <td "_$$HDSTYLE_">"_$G(%ARG("MEDAT"))_"</td>",!
 W "  <td >"_$$^%W1DICT("ADDATE")_"</td>",!
 W "  <td "_$$HDSTYLE_">"_$G(%ARG("ADDAT"))_"</td>",!
 W " </tr>",!
 W "</table>",!
 ;
 W "<table dir="""_$$^%W1DIR_""" width=""80%"">"
 W " <tr style=""font-size:"_$$^W3FSZ(11)_""">"
 W "  <td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("PAGE")_" : "_PG_"</td>",!
 W " </tr>",!
 W "</table>",!
 W "<br />",!
 ;
 W "<table dir="""_$$^%W1DIR_""" border=""1"" width=""80%"" cellspacing=""0"">",!
 W " <tr style=""background-color:"_$$BGCOLOR^W4CSS_";color:white"" >"
 W "  <th>"_$$^%W1DICT("DATE")_"</th>"
 W "  <th>"_$$^%W1DICT("KINDOFDOCUMENT")_"</th>"
 W "  <th>"_$$^%W1DICT("ORGANIZATION")_"</th>"
 W "  <th>"_$$^%W1DICT("NUMBEROFDOC")_"</th>"
 ;;W "  <th>"_$$^%W1DICT("SUMOFDOC")_"</th>"
 W "  <th>"_$$^%W1DICT("INCOME")_"</th>"
 W "  <th>"_$$^%W1DICT("RATE")_"</th>"
 W "  <th>"_$$^%W1DICT("PROFIT")_"</th>"
 W " </tr>",!
 Q
 ;
RKV(RKV,COLOR,IT) ;
 I $G(COLOR)="" S COLOR="black"
 I 'RKV S RKV=""
 I RKV S RKV=$J(RKV,2,2)
 S STYLE=" style=""color:"_COLOR
 I RKV<0 S STYLE=" style=""color:red"
 I $G(IT) S STYLE=STYLE_";font-weight:bold"
 S STYLE=STYLE_""""
 W "<td dir=""LTR"" "_$$^%W1ALIGN_" "_STYLE_" >&nbsp;"_RKV_"&nbsp;</td>"
 Q
 ;
SUGHB(NOM) ;
 N LK
 S LK=$G(@$$^W4GL("KLIN")@("H",NOM))
 I LK["+" Q 2
 I LK["W" Q 5
 Q 4
 ;
SUGHBZ(NOM) ;
 N LK
 S LK=$G(@$$^W4GL("KLIN")@("TZ",NOM))
 I LK["W" Q 7
 Q 6
 ;
HDSTYLE(STAM) ;
 Q " style=""color:brown;font-weight:bold"""
 ;
NAMEORG(ORG,SUGTD) ;
 N ORG1
 I $G(SUGT)<15 S ORG1=$$H2U^%L1FRM($$LKH^W4L(ORG))
 I $G(SUGT)>14 S ORG1=$$H2U^%L1FRM($$NAME^W4SPK(ORG))
 Q ORG_" "_ORG1
 ;
COLOR(SUGTD) ;
 I '$G(SUGTD) Q "black"
 I SUGTD=6!(SUGTD=7)!(SUGTD=16) Q "red"
 I SUGTD=15 Q "darkred"
 Q "black"
 
 
 

W4DSPP ; [ 31.01.19 10:21 ] [ 12.05.17 17:44 ] [ 01.04.17 13:01 ] 
 ;--- INPUT - DAT1,DAT2
 N (JB,%ARG,%REM)
 ;
 D ^%W1ARG
 W "<div id=""divbut"">"
 W "<br />",!
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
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
 D ^%W1PCVRM
 I '$D(@VRM) D
 .D FRM(JB,MEDAT,ADDAT,MESPK,ADSPK) ;
 D PC
 Q
 ;
 ;
FRM(JB,MEDAT,ADDAT,MESPK,ADSPK) ;
 N (JB,%ARG,%REM,MEDAT,ADDAT,MESPK,ADSPK)
 D PRM K @VRM
 ;
 D KLFKP
 ;
 S SHS=0,FIN=0
 S SSUMH=0,SSUMZ=0,SUMH=0,SUMZ=0 K STRINGP
 ;
 K @TEMPL
 S N="" F  S N=$O(@$$^W4GL("KLF")@(N)) Q:N=""  D
 .N N1 S N1=$TR(N,"-","")
 .N MESTRING1 S MESTRING1=$TR(MESTRING,"-","")
 .N ADSTRING1 S ADSTRING1=$TR(ADSTRING,"-","")
 .I MESTRING?1U.E,$E(N1,1,$L(MESTRING1))'=MESTRING1 Q
 .I MESTRING1'?1U.E,N1<MESTRING1 Q
 .I ADSTRING1'?1U.E,N1>ADSTRING1 Q
 .S SUGL=$$SUGL^W4L(N) I 'SUGL S SUGL=1
 .I SUGL<$G(MESUGL) Q
 .I $G(ADSUGL),SUGL>ADSUGL Q
 .;;I $$SLAVE(N),'$D(@$$^W4GL("KLF")@(N,"H")),'$D(@$$^W4GL("KLF")@(N,"TZ")),'$D(@$$^W4GL("KLF")@(N,"CB")),'$D(@$$^W4GL("P1LHB")@(N)) Q
 .S @TEMPL@(N)=N
 ;
 S NNN="" F  S NNN=$O(@TEMPL@(NNN)) Q:NNN=""  I NNN'="PC" S STRING=NNN D
 .S SUMH=0,SUMZ=0,SHZ=0 K M
 .S FIRST=1
 .
 .D  ; -- HISHUV ITRA KODEMET
 ..N KLOST,ITRA0,ITRA1
 ..S DAT0=$$^%L1DC(DAT1,"2-1")
 ..;
 ..D BDKRKZ(STRING)
 ..
 ..I $$GAMHZ D ^W4KLOST S ITRA=ITRA0 Q  ;-- KOLEL HAZMANOT
 ..I $$CBHB S ITRA=$$CBH^W4KLOST(STRING,$$^%L1DC($$^%L1DC(DAT0,1),3)) ; HESB & KAB
 .
 .S DAT=$$CR^W4DTL(DAT0)
 .F  S DAT=$O(@KLFKP@(DAT)) Q:DAT=""  S DT=$$DT^W4DTL(DAT) I DT'<DT1 D
 ..S DOC="" F  S DOC=$O(@KLFKP@(DAT,DOC)) Q:DOC=""  D
 ...I '$$DEBT!'$$ZHUT(DOC),DT>DT2 Q
 ...I $$CBHB,DOC'="H",DOC'="CB",DOC'="TZ" Q
 ...I $$GAMHZ,DOC'="H",DOC'="CB",DOC'="TZ",DOC'="HZ",DOC'="HMK",DOC'="TM" Q
 ...I $$GAMHZ,DOC="HMK"!(DOC="TM"),'$$^W4LKH Q
 ...;
 ...S NUMBER="" F  S NUMBER=$O(@KLFKP@(DAT,DOC,NUMBER)) Q:NUMBER=""  D  I $D(M) D SETST
 ....K M
 ....S STR=$G(^(NUMBER))
 ....I FIRST D
 .....S FIRST=0
 .....S M("SUGTD")=0
 .....S M("ZHUT")="",M("HOVA")="",M("NOMTD")=""
 .....N DAT S DAT=$$CR^W4DTL(DAT1)_"0000"
 .....S M("ITRA")=$J(ITRA,2,2),M("SUMH")=ITRA
 .....D SETST
 ....
 ....S M("ZHUT")=$P(STR,"\",1)
 ....S M("HOVA")=$P(STR,"\",2)
 ....I +M("HOVA")=+M("ZHUT"),DOC'="H",DOC'="TZ",DOC'="HMK" K M Q
 ....S M("SUMH")=$S(M("HOVA"):M("HOVA"),M("ZHUT"):M("ZHUT"),1:$P(STR,"\",3))
 ....S M("TRH")=$$^%L1DC(DAT,1)
 ....S M("SUGTD")=$S(DOC="HZ":1,DOC="H":$$SUGHB(NUMBER),DOC="CB":3,DOC="TZ":$$SUGHBZ(NUMBER),DOC["HMK":$$SUGHMK(NUMBER),DOC="TM":10,1:"")
 ....S M("NOMTD")=$S(NUMBER<0:-NUMBER,1:$P(NUMBER,"-",1,2))
 ....
 ....I DOC="HZ"!(DOC="TM"),$$HB(STRING,DOC,NUMBER) D  Q
 .....S M("ZHUT")="",M("HOVA")=""
 ....D  ; I $G(ASONLY)=2 D  ; *** LEV 26/02/15
 .....I DOC="H"&NUMBER>0,M("SUMH") S M("HOVA")=$J(M("SUMH"),2,2)
 .....I DOC="TZ"!(NUMBER<0),M("SUMH") S M("HOVA")=$J(-M("SUMH"),2,2),M("ZHUT")=""
 ....
 ....I +M("HOVA")=+M("ZHUT"),DOC="H"!(DOC="TZ") S M("ZHUT")=""
 ....S M("ITRA")=ITRA+M("HOVA")-M("ZHUT"),ITRA=M("ITRA")
 ....
 ....D SUMHZ
 ...Q
 ..Q
 .Q
 ;
 D PUT^%W1PRM("W4DSPP",1)
 Q
 ;
 ;
PC ;
 D PRM
 ;
 W "<div align=""center"">",!
 S IL=0,PG=1,RSIZE=33,SHLN=0,SSHLN=0
 S (SSHOV,SSZHUT,SLITRA,LITRA)=0
 ;
 S SPK="" F IL=1:1 S SPK=$O(@VRM@(SPK)) Q:SPK=""  D
 .S (SHOV,SZHUT)=0
 .I IL=1 D KOT(SPK) S SHLN=SHLN+3
 .I IL>1 D PAGEBREAK
 .S DAT="" F  S DAT=$O(@VRM@(SPK,DAT)) Q:DAT=""  D
 ..S SUGTD="" F  S SUGTD=$O(@VRM@(SPK,DAT,SUGTD)) Q:SUGTD=""  D
 ...S NOMTD="" F  S NOMTD=$O(@VRM@(SPK,DAT,SUGTD,NOMTD)) Q:NOMTD=""  D
 ....S NP="" F  S NP=$O(@VRM@(SPK,DAT,SUGTD,NOMTD,NP)) Q:NP=""  D
 .....N A S A=$G(^(NP)) Q:A=""
 .....S SHLN=SHLN+1,SSHLN=SSHLN+1
 .....I SHLN>RSIZE D PAGEBREAK
 .....N DOP S DOP="" I SUGTD=4 S DOP="HY"
 .....S PRM=SPK_"n"_SUGTD_"n"_NOMTD_DOP_"n"_NP
 .....W "<tr onClick=""OnClickTr('"_PRM_"')"""
 .....W " style=""cursor:pointer"
 .....W """"
 .....W " >"
 .....W " <td align=""center"">"_$$^%L1DC(DAT,1)_"</td>"
 .....W " <td>&nbsp;"
 .....I SUGTD=0 W "<b>"
 .....W $$H2U^%L1FRM($$NAMEDOC(SUGTD))
 .....N HBN S HBN=$$HBN(SPK,"HZ",NOMTD)
 .....I SUGTD=1,HBN W " [ "_$$H2U^%L1FRM("'yg")_" "_HBN_" ]"
 .....I SUGTD=0 W "</b>"
 .....W "</td>"
 .....W "<td "
 .....I PRM=$$GET^%W1PRM("DLKPCUR") W " style=""border:solid 2px brown"""
 .....W " >&nbsp;"_NOMTD_"</td>"
 .....D RKV($P(A,"\"),$S(SUGTD=6!(SUGTD=7):"red",1:""),$S(SUGTD=0:1,1:"")) ;- SHUM BE TEUDA
 .....D RKV($P(A,"\",2),"darkblue") S SHOV=SHOV+$P(A,"\",2)
 .....D RKV($P(A,"\",3),"green") S SZHUT=SZHUT+$P(A,"\",3)
 .....D RKV($P(A,"\",4),"black") S LITRA=$P(A,"\",4)
 .....W "</tr>",!
 .;---------------------- ITOGO -------
 .W "<tr style=""background-color:yellow;font-weight:bold"">"
  .W " <td>"_$$^%W1DICT("TOTAL")_"</td>"
  .W " <td>&nbsp;</td>"
  .W " <td>&nbsp;</td>"
  .W " <td>&nbsp;</td>"
  .
  .S SSHOV=SSHOV+SHOV
  .S SSZHUT=SSZHUT+SZHUT
  .S SLITRA=SLITRA+LITRA
  .
  .D RKV(SHOV,"darkblue",1)
  .D RKV(SZHUT,"green",1)
  .D RKV(LITRA,"black",1)
 .W "</tr>",!
 .
 ;
 I 'SSHLN D
 .W "<script>",!
 .W " MsgA('NODATA!')",!
 .W " Back()",!
 .W "</script>",!
 ;
  W "<tr style=""font-weight:bold;background-color:yellow"">"
  W " <td>"_$$^%W1DICT("TOTALALLCUSTOMERS")_"</td>"
  W " <td>&nbsp;</td>"
  W " <td>&nbsp;</td>"
  W " <td>&nbsp;</td>"
  D RKV(SSHOV,"darkblue",1)
  D RKV(SSZHUT,"green",1)
  D RKV(SLITRA,"black",1)
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 K @TEMPL
 K @VRM
 Q
 ;
TEMPL S TEMPL=$$^W4MAIN("TEMPL")
 Q
KLFKP S KLFKP=$$^W4GL("KLF")_"(STRING,""KP"")"
 Q
SUMHZ ;
 S SUMH=SUMH+M("HOVA"),SUMZ=SUMZ+M("ZHUT")
 S SSUMH=SSUMH+M("HOVA"),SSUMZ=SSUMZ+M("ZHUT")
 Q
 ;
HB(STRING,DOC,NOMTD) ;
 N OK S OK=0
 N NOMTD S NOMTD=$$^W4NOMTD(NOMTD,DOC)
 I $D(@$$^W4GL("P1HL1")@(STRING,NOMTD,"HSB")) Q 1
 N I F I=1:1:20 I $D(@$$^W4GL("P1HL1")@(STRING,NOMTD,I,"HSB")) S OK=1 Q
 I OK Q OK
 N LK S LK=""
 F  S LK=$O(@$$^W4GL("P1EZLI")@(STRING,LK)) Q:LK=""  D
 .I $D(@$$^W4GL("P1HL1")@(LK,NOMTD,"HSB")) S OK=1 Q
 .N I F I=1:1:20 I $D(@$$^W4GL("P1HL1")@(LK,NOMTD,I,"HSB")) S OK=1 Q
 Q OK
 ;
 ;
HBN(STRING,DOC,NOMTD) ;
 N OK S OK=0
 N NOMTD S NOMTD=$$^W4NOMTD(NOMTD,DOC)
 N ST S ST=""
 N I F I=1:1:20 I $D(@$$^W4GL("P1HL1")@(STRING,NOMTD,I,"HSB")) D
 .S ST=ST_$G(^("HSB"))_","
 I $L(ST) Q $E(ST,1,$L(ST)-1)
 ;
 N LK S LK=""
 F  S LK=$O(@$$^W4GL("P1EZLI")@(STRING,LK)) Q:LK=""  D
 .I $D(@$$^W4GL("P1HL1")@(LK,NOMTD,"HSB")) S OK=1 Q
 .N I F I=1:1:20 I $D(@$$^W4GL("P1HL1")@(LK,NOMTD,I,"HSB")) D
 ..S ST=ST_$G(^("HSB"))_","
 I $L(ST) S ST=$E(ST,1,$L(ST)-1)
 Q ST
 ;
SETST ;
 N NP,IND1,IND2,IND3
 S IND2=$G(M("SUGTD")) I IND2="" S IND2="-"
 S IND3=$G(M("NOMTD")) I IND3="" S IND3="-"
 S NP=$O(@VRM@(STRING,DAT,IND2,IND3,9999),-1)+1
 S @VRM@(STRING,DAT,IND2,IND3,NP)=$G(M("SUMH"))_"\"_$G(M("HOVA"))_"\"_$G(M("ZHUT"))_"\"_$G(M("ITRA"))
 Q
 ;
SLAVE(SPK) ;
 I $G(@$$^W4GL("P1EZL")@(SPK)) Q 1
 Q 0
GAMHZ(STAM)
 Q $$GAMHZ^W4DLKM
 ;
CBHB(STAM)
 Q $$CBHB^W4DLKM
 ;
NAMEDOC(SUGTD) ;
 N SUGTD1
 S SUGTD1=""
 I SUGTD=0 Q "zncew dxzi"
 I SUGTD=1 Q "dpnfd"
 I SUGTD=2 Q "fekix zipeayg"
 I SUGTD=3 Q "dlaw"
 I SUGTD=4 Q "'ci zipeayg"
 I SUGTD=5 Q "'tn zipeayg"
 I SUGTD=6 Q "iekif zipeayg"
 I SUGTD=7 Q "'tn iekif zipeayg"
 I SUGTD=8 Q "dlaw/qn zipeayg"
 I SUGTD=9 Q "'tn dlaw/qn zipeayg"
 I SUGTD=10 Q "gelyn zcerz"
 I SUGTD=11 Q "iekif fekix zipeayg"
 Q SUGTD1
 ;
PAGEBREAK ;
 W "</table>",!
 W "<p style=""page-break-before:always"">",!
 S PG=PG+1
 D KOT(SPK)
 S SHLN=0
 Q
 ;
KOT(SPK) ;
 W "<span dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold;"_$$FONTFM^W3CSS_""">"_SPK_" "_$$H2U^%L1FRM($$SPK^W4L(SPK))_"</span><br />",!
 ;
 W "<table dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(12)_""" "
 W " width=""80%"">"
 D MEADL
 ;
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
 W "  <td>"_$$H2U^%L1FRM($$KTVM^W4L(SPK))_"</td>",!
 W "  <td>"_$$^%W1DICT("TEL")_" : "_$$TELB^W4L(SPK)_"</td>",!
 W "  <td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("PAGE")_" : "_PG_"</td>",!
 W " </tr>",!
 ;
 W "</table>",!
 W "<br />",!
 ;
 W "<table class=""rep"" dir="""_$$^%W1DIR_""" border=""0"" "
  W " width=""80%"" cellspacing=""0"">",!
 W " <tr style=""background-color:"_$$BGCOLOR^W4CSS_";color:white"" >"
 W "  <th>"_$$^%W1DICT("DATE")_"</th>"
 W "  <th>"_$$^%W1DICT("KINDOFDOCUMENT")_"</th>"
 W "  <th>"_$$^%W1DICT("NUMBEROFDOC")_"</th>"
 W "  <th>"_$$^%W1DICT("SUMOFDOC")_"</th>"
 W "  <th>"_$$^%W1DICT("HOVA")_"</th>"
 W "  <th>"_$$^%W1DICT("ZHUT")_"</th>"
 W "  <th>"_$$^%W1DICT("ITRA")_"</th>"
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
SUGHB(NOM) ;
 N LK
 I NOM<0 Q 11
 S LK=$G(@$$^W4GL("KLIN")@("H",NOM))
 I LK["+" Q 2
 I LK["W" Q 5
 Q 4
 ;
SUGHBZ(NOM) ;
 N LK
 S LK=$G(@$$^W4GL("KLIN")@("TZ",NOM))
 I LK["W" Q 7
 I LK["+" Q 11
 Q 6
 ;
SUGHMK(NOM) ;
 N LK
 S LK=$G(@$$^W4GL("KLIN")@("HMK",NOM))
 I LK["W" Q 9
 Q 8
 ;
HDSTYLE(STAM) ;
 Q " style=""color:brown;font-weight:bold"""
 ;
DEBT(STAM) ;
 Q +$G(%ARG("DEBT"))
 ;
ZHUT(DOC) ;
 I $G(DOC)="CB" Q 1
 Q 0
 ;
MEADL ;
 W " <tr>"
 W "  <td >"_$$^%W1DICT("MESUGL")_"</td>",!
 W "  <td "_$$HDSTYLE_">"_MESUGL_" "_MESUGL1_"</td>",!
 W "  <td >"_$$^%W1DICT("ADSUGL")_"</td>",!
 W "  <td "_$$HDSTYLE_">"_ADSUGL_" "_ADSUGL1_"</td>",!
 W " </tr>",!
 ;
 W " <tr>"
 W "  <td >"_$$^%W1DICT("MESPK")_"</td>",!
 W "  <td "_$$HDSTYLE_">"_MESPK_"</td>",!
 W "  <td >"_$$^%W1DICT("ADSPK")_"</td>",!
 W "  <td "_$$HDSTYLE_">"_ADSPK_"</td>",!
 W " </tr>",!
 Q
 ;
PRM ;
 D ^%W1PCVRM
 D TEMPL
 S %ARG("MEKVZ")=$G(MEKVZ)
 S %ARG("ADKVZ")=$G(ADKVZ)
 S PRTN=$$^%W1JB
 S DAT1=$$^%L1DC(MEDAT,2)
 S DAT2=$$^%L1DC(ADDAT,2)
 S MESTRING=$TR(MESPK,"-","")
 I MESTRING,MESTRING<1000,'$$^W4LKH S MESTRING=1000
 S ADSTRING=$TR(ADSPK,"-","")
 D MEADSUGL^W4DLKM
 S:'ADSTRING (ADSTRING,ADSPK)=99999999999
 S:'ADSUGL ADSUGL=99999
 ;;S ASONLY=3-ASONLY
 S DT1=$$^%L1DC(DAT1,4)
 S DT2=$$^%L1DC(DAT2,4)
 Q
 ;
BDKRKZ(STRING) ;
 N DAT,OK
 N GLRKZ S GLRKZ=$$^W4GL("P1LHB")
 N GLKL S GLKL=$$^W4GL("KLF")
 N NUM S NUM="" F  S NUM=$O(@GLRKZ@(STRING,NUM)) Q:NUM=""  D
 .N DT0 S DT0=$G(@GLRKZ@(STRING,NUM,"HB","DF")) Q:'DT0
 .N DAT0 S DAT0=$ZD(DT0,"YYYYMMDD")_"0000"
 .N SUM S SUM=$G(@GLRKZ@(STRING,NUM,"HB","SHUM")) Q:'SUM
 .S OK=0
 .S DAT=DAT0 F  S DAT=$O(@GLKL@(STRING,"KP",DAT)) Q:DAT=""  D  Q:OK
 ..I $D(@GLKL@(STRING,"KP",DAT,"H",NUM)) S OK=1
 .Q:OK  Q:NUM<1
 .S DAT=$E(DAT0,1,8)_"0099"
 .S @GLKL@(STRING,"KP",DAT,"H",NUM)="\\"_SUM
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

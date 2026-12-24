W4DLKP ; [ 30.01.25 16:13 ] [ 14.11.19 11:58 ] [ 14.02.19 05:39 ] 
 ;--- INPUT - DAT1,DAT2
 ;
 ;           ASONLY = 1 (KOLEL HAZMANOT , 2 -HESB & LAK BILVAD )
 ;           PRATI - ONE CUSTOMER ONLY
 N (JB,%ARG,%REM)
 ;
 S SH=0,TMPS111=$$^W4MAIN("TMPS111") K @TMPS111
 S DL=8
 D DR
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
   W " <td>"
    D ROUNDBUT^%W1JS("CSRPrint",$$^%W1DICT("CSRPRINT"),"CSRPrint()","color:green",",,,180")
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
 ;
 I '$D(@VRM) D
 .D FRM(JB,MEDAT,ADDAT,MELKH,ADLKH,$G(MEKVZ),$G(ADKVZ),ASONLY,$G(DEBT)) ;
 ;
 D PC
 Q
 ;
 ;
FRM(JB,MEDAT,ADDAT,MELKH,ADLKH,MEKVZ,ADKVZ,ASONLY,DEBT) ;
 N (JB,%ARG,%REM,MEDAT,ADDAT,MELKH,ADLKH,MEKVZ,ADKVZ,ASONLY,DEBT)
 D DR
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
 ..;;D BDKRKZ(STRING) ; --> 14/02/18
 ..
 ..I $$GAMHZ D ^W4KLOST S ITRA=ITRA0 Q  ;-- KOLEL HAZMANOT
 ..I $$CBHB S ITRA=$$CBH^W4KLOST(STRING,$$^%L1DC($$^%L1DC(DAT0,1),3)) ; HESB & KAB
 .
 .S DAT=$$CR^W4DTL(DAT0)
 .F  S DAT=$O(@KLFKP@(DAT)) Q:DAT=""  S DT=$$DT^W4DTL(DAT) I DT'<DT1 D
 ..S DOC="" F  S DOC=$O(@KLFKP@(DAT,DOC)) Q:DOC=""  D
 ...I '$$DEBT!'$$ZHUT(DOC),DT>DT2 Q
 ...I $$CBHB,DOC'="H",DOC'="CB",DOC'="TZ" Q
 ...I $$GAMHZ,DOC'="H",DOC'="CB",DOC'="TZ",DOC'="HZ",DOC'="HMK",DOC'="TM",DOC'="TMZ" Q
 ...I $$GAMHZ,DOC="HMK",'$$^W4LKH Q
 ...;
 ...S NUMBER="" F  S NUMBER=$O(@KLFKP@(DAT,DOC,NUMBER)) Q:NUMBER=""  D  I $D(M) S DATV=$$DATV(DAT) D SETST
 ....K M
 ....S STR=$G(^(NUMBER))
 ....I FIRST D
 .....S FIRST=0
 .....S M("SUGTD")=0
 .....S M("ZHUT")="",M("HOVA")="",M("NOMTD")=""
 .....N DATV S DATV=$$CR^W4DTL(DAT1)_"0000"
 .....S M("ITRA")=$J(ITRA,DR,DR),M("SUMH")=ITRA
 .....D SETST
 ....
 ....S M("ZHUT")=$P(STR,"\",1)
 ....S M("HOVA")=$P(STR,"\",2)
 ....I +M("HOVA")=+M("ZHUT"),DOC'="H",DOC'="TZ",DOC'="HMK" K M Q
 ....S M("TRH")=$$^%L1DC(DAT,1)
 ....S M("SUGTD")=$S(DOC="HZ":1,DOC="H":$$SUGHB(NUMBER),DOC="CB":3,DOC="TZ":$$SUGHBZ(NUMBER),DOC["HMK":$$SUGHMK(NUMBER),DOC="TM":10,DOC="TMZ":12,1:"")
 ....;;I $$ZIC(M("SUGTD")),M("HOVA"),'M("ZHUT") S M("ZHUT")=-M("HOVA"),M("HOVA")=""
 ....S M("SUMH")=$S(M("HOVA"):M("HOVA"),M("ZHUT"):M("ZHUT"),1:$P(STR,"\",3))
 ....S M("NOMTD")=$S(NUMBER<0:-NUMBER,1:$P(NUMBER,"-",1,2))
 ....
 ....I DOC="HZ"!(DOC="TM")!(DOC="TMZ"),$$HB(STRING,DOC,NUMBER) D  Q
 .....S M("ZHUT")="",M("HOVA")=""
 ....
 ....D  ; I $G(ASONLY)=2 D  ; *** LEV 26/02/15
 .....I DOC="H"&NUMBER>0,M("SUMH") S M("HOVA")=$J(M("SUMH"),DR,DR)
 .....I DOC="TZ"!(NUMBER<0),M("SUMH") S M("HOVA")=$J(-M("SUMH"),DR,DR),M("ZHUT")=""
 ....
 ....I +M("HOVA")=+M("ZHUT"),DOC="H"!(DOC="TZ") S M("ZHUT")=""
 ....S M("ITRA")=ITRA+M("HOVA")-M("ZHUT"),ITRA=M("ITRA")
 ....
 ....D SUMHZ
 ...Q
 ..Q
 .Q
 ;
 D PUT^%W1PRM("W4DLKP",1)
 Q
 ;
 ;
DATV(DAT) ;
 I $L(DAT)=12 Q DAT
 N DATV S DATV=$$CR^W4DTL(DAT)
 I $L(DATV)<12 S DATV=$E(DATV_"00000000000",1,12)
 Q DATV
 ;
PC ;
 D PRM
 ;
 W "<div align=""center"">",!
 S IL=0,PG=1,RSIZE=33,SHLN=0,SSHLN=0
 S (SSHOV,SSZHUT,SLITRA,LITRA)=0
 ;
 S LKH="" F IL=1:1 S LKH=$O(@VRM@(LKH)) Q:LKH=""  D
 .S (SHOV,SZHUT)=0
 .I IL=1 D KOT(LKH) S SHLN=SHLN+3
 .I IL>1 D PAGEBREAK
 .S DAT="" F  S DAT=$O(@VRM@(LKH,DAT)) Q:DAT=""  D
 ..S SUGTD="" F  S SUGTD=$O(@VRM@(LKH,DAT,SUGTD)) Q:SUGTD=""  D
 ...S NOMTD="" F  S NOMTD=$O(@VRM@(LKH,DAT,SUGTD,NOMTD)) Q:NOMTD=""  D
 ....S NP="" F  S NP=$O(@VRM@(LKH,DAT,SUGTD,NOMTD,NP)) Q:NP=""  D
 .....N A S A=$G(^(NP)) Q:A=""
 .....S SHLN=SHLN+1,SSHLN=SSHLN+1
 .....I SHLN>RSIZE D PAGEBREAK
 .....N DOP S DOP="" I SUGTD=4 S DOP="HY"
 .....S PRM=LKH_"n"_SUGTD_"n"_NOMTD_DOP_"n"_NP
 .....W "<tr onClick=""OnClickTr('"_PRM_"')"""
 .....W " style=""cursor:pointer"
 .....W """"
 .....W " >"
 .....W " <td align=""center"">"_$$^%L1DC(DAT,1)_"</td>"
 .....S STC=$$^%L1DC(DAT,1)
 .....W " <td>&nbsp;"
 .....I SUGTD=0 W "<b>"
 .....W $$H2U^%L1FRM($$NAMEDOC(SUGTD))
 .....S STC=$$HBR^%L1FRM($$NAMEDOC(SUGTD),18)_" "_STC
 .....N HBN S HBN=$$HBN(LKH,"HZ",NOMTD)
 .....I SUGTD=1,HBN D
 ......W " [ "_$$H2U^%L1FRM("'yg")_" "_HBN_" ]"
 ......S STC="[ "_$J(HBN,6)_" 'yg ] "_STC
 .....I SUGTD=0 W "</b>"
 .....W "</td>"
 .....W "<td "
 .....I PRM=$$GET^%W1PRM("DLKPCUR") W " style=""border:solid 2px brown"""
 .....W " >&nbsp;"_NOMTD_"</td>"
 .....S STC=$J(NOMTD,DL)_" "_STC D S1
 .....D RKV($P(A,"\"),$S(SUGTD=6!(SUGTD=7):"red",1:""),$S(SUGTD=0:1,1:"")) ;- SHUM BE TEUDA
 .....S STC=$J($P(A,"\"),DL,2)
 .....D RKV($P(A,"\",2),"darkblue") S SHOV=SHOV+$P(A,"\",2)
 .....S STC=$J($P(A,"\",2),DL,2)_" "_STC
 .....D RKV($P(A,"\",3),"green") S SZHUT=SZHUT+$P(A,"\",3)
 .....S STC=$J($P(A,"\",3),DL,2)_" "_STC
 .....D RKV($P(A,"\",4),"black") S LITRA=$P(A,"\",4)
 .....S STC=$J($P(A,"\",4),DL,2)_" "_STC D S1 S STC="" D S1
 .....W "</tr>",!
 .;---------------------- ITOGO -------
 .D KAV
 .W "<tr style=""background-color:yellow;font-weight:bold"">"
  .W " <td>"_$$^%W1DICT("TOTAL")_"</td>"
  .W " <td>&nbsp;</td>"
  .W " <td>&nbsp;</td>"
  .W " <td>&nbsp;</td>"
  .S STC=$$TV^%W1DICT($$^%W1LNG,"TOTAL") D S1
  .S SSHOV=SSHOV+SHOV
  .S SSZHUT=SSZHUT+SZHUT
  .S SLITRA=SLITRA+LITRA
  .
  .D RKV(SHOV,"darkblue",1)
  .S STC=$J("",DL)
  .S STC=$J(SHOV,DL,2)_" "_STC
  .D RKV(SZHUT,"green",1)
  .S STC=$J(SZHUT,DL,2)_" "_STC
  .D RKV(LITRA,"black",1)
  .S STC=$J(LITRA,DL,2)_" "_STC D S1
  .D KAV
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
  S STC=$$TV^%W1DICT("H","TOTALALLCUSTOMERS") D S1
  W " <td>&nbsp;</td>"
  W " <td>&nbsp;</td>"
  W " <td>&nbsp;</td>"
  D RKV(SSHOV,"darkblue",1)
  S STC=$J("",DL)
  S STC=$J(SSHOV,DL,2)_" "_STC
  D RKV(SSZHUT,"green",1)
  S STC=$J(SSZHUT,DL,2)_" "_STC
  D RKV(SLITRA,"black",1)
  S STC=$J(SLITRA,DL,2)_" "_STC D S1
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
 S NOMTD=$$^W4NOMTD(NOMTD,DOC)
 I $D(@$$^W4GL("P1HL1")@(STRING,NOMTD,"HSB")) Q 1
 N I F I=1:1:20 I $D(@$$^W4GL("P1HL1")@(STRING,NOMTD,I,"HSB")) S OK=1 Q
 I OK Q OK
 N LK S LK=""
 F  S LK=$O(@$$^W4GL("P1EZLI")@(STRING,LK)) Q:LK=""  D
 .I $D(@$$^W4GL("P1HL1")@(LK,NOMTD,"HSB")) S OK=1 Q
 .N I F I=1:1:20 I $D(@$$^W4GL("P1HL1")@(LK,NOMTD,I,"HSB")) S OK=1 Q
 Q OK
 ;
HBN(STRING,DOC,NOMTD) ;
 N OK S OK=0
 S NOMTD=$$^W4NOMTD(NOMTD,DOC)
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
 ;
SETST ;
 ;
 N NP,IND1,IND2,IND3
 S IND2=$G(M("SUGTD")) I IND2="" S IND2="-"
 S IND3=$G(M("NOMTD")) I IND3="" S IND3="-"
 S NP=$O(@VRM@(STRING,DATV,IND2,IND3,9999),-1)+1
 S @VRM@(STRING,DATV,IND2,IND3,NP)=$G(M("SUMH"))_"\"_$G(M("HOVA"))_"\"_$G(M("ZHUT"))_"\"_$G(M("ITRA"))
 Q
 ;
SLAVE(LKH) ;
 I $G(@$$^W4GL("P1EZL")@(LKH)) Q 1
 Q 0
GAMHZ(STAM)
 Q $$GAMHZ^W4DLKM
 ;
CBHB(STAM)
 Q $$CBHB^W4DLKM
 ;
ZIC(SUGTD) ;
 I SUGTD=6!(SUGTD=7)!(SUGTD=11)!(SUGTD=12) Q 1
 Q 0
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
 I SUGTD=12 Q "xfgd zcerz"
 Q SUGTD1
 ;
PAGEBREAK ;
 W "</table>",!
 W "<p style=""page-break-before:always"">",!
 S PG=PG+1
 S STC=$C(10,10,10,10) D S1
 D KOT(LKH)
 S SHLN=0
 Q
 ;
KOT(LKH) ;
 I $G(%ARG("MELKH")),$G(%ARG("MELKH"))=$G(%ARG("ADLKH")) D DIVEX(LKH)
 W "<span dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold;"_$$FONTFM^W3CSS_""">"_LKH_" "_$$H2U^%L1FRM($$LKH^W4L(LKH))_"</span><br />",!
 S STC=$$LKH^W4L(LKH)_" "_LKH D S1C
 ;
 W "<table dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(12)_""" "
 W " width=""80%"">"
 D MEADL
 ;
 W " <tr>"
 W "  <td >"_$$^%W1DICT("MEDATE")_"</td>",!
 S STC=$$TV^%W1DICT("H","MEDATE")
 W "  <td "_$$HDSTYLE_">"_$G(%ARG("MEDAT"))_"</td>",!
 S STC=$G(%ARG("MEDAT"))_" "_STC
 W "  <td >"_$$^%W1DICT("ADDATE")_"</td>",!
 S STC=$$TV^%W1DICT("H","ADDATE")_" "_STC
 W "  <td "_$$HDSTYLE_">"_$G(%ARG("ADDAT"))_"</td>",!
 S STC=$G(%ARG("ADDAT"))_" "_STC D S1C
 W " </tr>",!
 W "</table>",!
 ;
 W "<table dir="""_$$^%W1DIR_""" width=""80%"">"
 W " <tr style=""font-size:"_$$^W3FSZ(11)_""">"
 W "  <td>"_$$H2U^%L1FRM($$KTVM^W4L(LKH))_"</td>",!
 S STC=$$KTVM^W4L(LKH) D S1C
 W "  <td>"_$$^%W1DICT("TEL")_" : "_$$TELB^W4L(LKH)_"</td>",!
 S STC=$$TELB^W4L(LKH)_" : "_$$TV^%W1DICT("H","TEL") D S1C
 W "  <td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("PAGE")_" : "_PG_"</td>",!
 W " </tr>",!
 ;
 W "</table>",!
 W "<br />",!
 ;
 W "<table class=""rep"" dir="""_$$^%W1DIR_""" border=""0"" "
  W " width=""80%"" cellspacing=""0"">",!
 W " <tr style=""background-color:"_$$BGCOLOR^W4CSS_";color:white"" >"
 D KAV
 W "  <th>"_$$^%W1DICT("DATE")_"</th>"
 W "  <th>"_$$^%W1DICT("KINDOFDOCUMENT")_"</th>"
 W "  <th>"_$$^%W1DICT("NUMBEROFDOC")_"</th>"
 W "  <th>"_$$^%W1DICT("SUMOFDOC")_"</th>"
 S STC=$$HBR^%L1FRM($$TV^%W1DICT("H","SUMOFDOC"),DL-1)
 W "  <th>"_$$^%W1DICT("HOVA")_"</th>"
 S STC=$$HBR^%L1FRM($$TV^%W1DICT("H","HOVA"),DL-2)_" : "_STC
 W "  <th>"_$$^%W1DICT("ZHUT")_"</th>"
 S STC=$$HBR^%L1FRM($$TV^%W1DICT("H","ZHUT"),DL-2)_" : "_STC
 W "  <th>"_$$^%W1DICT("ITRA")_"</th>"
 S STC=$$HBR^%L1FRM($$TV^%W1DICT("H","ITRA"),DL-2)_" : "_STC D S1
 W " </tr>",!
 D KAV
 Q
 ;
RKV(RKV,COLOR,IT) ;
 I $G(COLOR)="" S COLOR="black"
 I 'RKV S RKV=""
 I RKV S RKV=$J(RKV,DR,DR)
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
 Q +$G(DEBT)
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
 W "  <td >"_$$^%W1DICT("MELKH")_"</td>",!
 W "  <td "_$$HDSTYLE_">"_MELKH_"</td>",!
 W "  <td >"_$$^%W1DICT("ADLKH")_"</td>",!
 W "  <td "_$$HDSTYLE_">"_ADLKH_"</td>",!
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
 S MESTRING=$TR(MELKH,"-","")
 I MESTRING,MESTRING<1000,'$$^W4LKH S MESTRING=1000
 S ADSTRING=$TR(ADLKH,"-","")
 D MEADSUGL^W4DLKM
 S:'ADSTRING (ADSTRING,ADLKH)=99999999999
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
 .N LKHR S LKHR=$G(@$$^W4GL("P1EZL")@(STRING))
 .I $L(LKHR)>3 S STRING=LKHR
 .S DAT=DAT0 F  S DAT=$O(@GLKL@(STRING,"KP",DAT)) Q:DAT=""  D  Q:OK
 ..I $D(@GLKL@(STRING,"KP",DAT,"H",NUM)) S OK=1
 .Q:OK  Q:NUM<1
 .S DAT=$E(DAT0,1,8)_"0099"
 .S @GLKL@(STRING,"KP",DAT,"H",NUM)="\\"_SUM
 Q
 ;
S1 ; 
 Q:'$$CSR
 S SH=SH+1
 S @TMPS111@(SH)=$J(STC,$$WD)
 Q 
 ;
S1C ;
 Q:'$$CSR
 S STC=$$CENTR^%L1FRM(STC,$$WD)
 D S1
 Q
 ;
CSR(STAM) ; 
 Q 1
 Q +$G(%ARG("CSR"))
 ;
KAV ;
 Q:'$$CSR
 N STC S STC=$TR($J("",$$WD)," ","-")
 D S1
 Q
 ;
WD(STAM) ; 
 Q 38 
 ;
PCCSR ; 
 N (JB,%ARG,%REM)
 D ^W4MDPPC Q:'$L($G(PRINT))
 S W4DELAY=""
 D ST^W4HZTH
 ;;K @$$^W4MAIN("TMPS111")
 D ^W4CUT(PRINT,$G(%MDP("CUT")))
 Q 
 ;
DR S DR=1 
 Q 
 ;
 ;
DIVEX(LKH) ; 
 N I,HD,DAT,SUGTD,NOMTD,NP,ST,STC,%W1PCEX
 N TMP S TMP=$$^%W1GLPRM K @TMP
 ;
 S HD="dxzi*zekf*daeg*dcerz mekq*dcerz 'qn*jnqn beq*jix`z"
 S HD=$$INVD^%L1FRM(HD,"*","*")
 S @TMP@("GLOUT",1)=HD
 S I=1
 ;
 S DAT="" F  S DAT=$O(@VRM@(LKH,DAT)) Q:DAT=""  D
 .S SUGTD="" F  S SUGTD=$O(@VRM@(LKH,DAT,SUGTD)) Q:SUGTD=""  D
 ..S NOMTD="" F  S NOMTD=$O(@VRM@(LKH,DAT,SUGTD,NOMTD)) Q:NOMTD=""  D
 ...S NP="" F  S NP=$O(@VRM@(LKH,DAT,SUGTD,NOMTD,NP)) Q:NP=""  D
 ....N A S A=$G(^(NP)) Q:A=""
 ....S ST=""
 ....S STC=$$^%L1DC(DAT,1) S ST=STC_"*"
 ....S STC=$$HBR^%L1FRM($$NAMEDOC(SUGTD),18) S ST=ST_STC_"*"
 .....S STC="[ "_$J(HBN,6)_" 'yg ]" S ST=ST_STC_"*"
 ....S STC=$J(NOMTD,DL) S ST=ST_STC_"*"
 ....S STC=$J($P(A,"\"),DL,2) S ST=ST_STC_"*"
 ....S STC=$J($P(A,"\",2),DL,2) S ST=ST_STC_"*"
 ....S STC=$J($P(A,"\",3),DL,2) S ST=ST_STC_"*"
 ....S STC=$J($P(A,"\",4),DL,2) S ST=ST_STC
 ....S I=I+1,@TMP@("GLOUT",I)=ST
 ;
 S %W1PCEX("NOHD")=""
 S %W1PCEX("NOHD1")=""
 ;
 D DIVEXC^%W1PC1("W4DLKP","%W1PCEX")
 Q  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

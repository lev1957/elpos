WLMREP ; [ 10.09.25 06:47 ] [ 09.09.25 16:56 ] [ 08.09.25 17:43 ] 
 ;--- INPUT - DAT1,DAT2
 ;
 ;           ASONLY = 1 (KOLEL HAZMANOT , 2 -HESB & LAK BILVAD )
 ;           PRATI - ONE CUSTOMER ONLY
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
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
 .D FRM(JB,MEDAT,ADDAT,MELKH,ADLKH) ;
 ;
 D PC
 Q
 ;
 ;
FRM(JB,MEDAT,ADDAT,MELKH,ADLKH) ;
 N (JB,%ARG,%REM,MEDAT,ADDAT,MELKH,ADLKH)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D DR
 D PRM
 K @VRM
 ;
 D GLNKD
 S GL=$$GL
 ;
 S SHS=0,FIN=0
 S SSUMH=0,SSUMZ=0,SUMH=0,SUMZ=0 K STRINGP
 ;
 K @TEMPL
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .N N1 S N1=$TR(N,"-","")
 .N MESTRING1 S MESTRING1=$TR(MESTRING,"-","")
 .N ADSTRING1 S ADSTRING1=$TR(ADSTRING,"-","")
 .I MESTRING?1U.E,$E(N1,1,$L(MESTRING1))'=MESTRING1 Q
 .I MESTRING1'?1U.E,N1<MESTRING1 Q
 .I ADSTRING1'?1U.E,N1>ADSTRING1 Q
 .S @TEMPL@(N)=N
 ;
 S NNN="" F  S NNN=$O(@TEMPL@(NNN)) Q:NNN=""  I NNN S STRING=NNN D
 .S SUMH=0,SUMZ=0,SHZ=0 K M
 .S FIRST=1
 .
 .S ITRA=$$ITRA(STRING,DT1-1)  ; -- HISHUV ITRA KODEMET
 .
 .F DT=DT1:1:DT2 D
 ..S HZ="" F  S HZ=$O(@GLNKD@(DT,HZ)) Q:HZ=""  D
 ...K M
 ...S STR=$G(^(HZ))
 ...I FIRST D
 ....S FIRST=0
 ....S M("ZHUT")="",M("HOVA")="",M("NOMTD")=""
 ....S M("ITRA")=$J(ITRA,DR,DR)
 ....D SETST
 ...
 ...S M("NOMTD")=HZ
 ...S M("HOVA")=$P(STR,"*",1)
 ...S M("ZHUT")=$P(STR,"*",2)
 ...S M("ITRA")=ITRA+M("HOVA")-M("ZHUT"),ITRA=M("ITRA")
 ...D SETST
 ;
 D PUT^%W1PRM("WLMREP",1)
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
 S LKH="" F IL=1:1 S LKH=$O(@VRM@(LKH)) Q:LKH=""  D
 .S (SHOV,SZHUT)=0
 .I IL=1 D KOT(LKH) S SHLN=SHLN+3
 .I IL>1 D PAGEBREAK
 .S DT="" F  S DT=$O(@VRM@(LKH,DT)) Q:DT=""  D
 ..S NOMTD="" F  S NOMTD=$O(@VRM@(LKH,DT,NOMTD)) Q:NOMTD=""  D
 ...N A S A=$G(^(NOMTD)) Q:A=""
 ...S SHLN=SHLN+1,SSHLN=SSHLN+1
 ...I SHLN>RSIZE D PAGEBREAK
 ...W "<tr onClick=""OnClickTr('"_NOMTD_"')"""
 ...W " style=""cursor:pointer"
 ...W """"
 ...W " >"
 ...W " <td align=""center"">"_$ZD(DT,"DD.MM.YY")_"</td>"
 ...W "<td "
 ...I NOMTD=$$GET^%W1PRM("DLMCUR") W " style=""border:solid 2px brown"""
 ...W " >&nbsp;"_NOMTD_"</td>"
 ...S STC=$ZD(DT,"DD.MM.YY")
 ...S STC=$J(NOMTD,DL)_" "_STC
 ...D RKV($P(A,"\",1),"darkblue") S SHOV=SHOV+$P(A,"\",1)
 ...S STC=$J($P(A,"\",1),7)_" "_STC
 ...D RKV($P(A,"\",2),"green") S SZHUT=SZHUT+$P(A,"\",2)
 ...S STC=$J($P(A,"\",2),7)_" "_STC
 ...D RKV($P(A,"\",3),"black") S LITRA=$P(A,"\",3)
 ...S STC=$J($P(A,"\",3),7)_" "_STC D S1 S STC="" D S1
 ...W "</tr>",!
 .;---------------------- ITOGO -------
 .D KAV
 .W "<tr style=""background-color:yellow;font-weight:bold"">"
 .W " <td>&nbsp;</td>"
 .W " <td>"_$$^%W1DICT("TOTAL")_"</td>"
 .S STC=$$TV^%W1DICT($$^%W1LNG,"TOTAL") D S1
 .S SSHOV=SSHOV+SHOV
 .S SSZHUT=SSZHUT+SZHUT
 .S SLITRA=SLITRA+LITRA
 .
 .D RKV(SHOV,"darkblue",1)
 .S STC=$J("",16)
 .S STC=$J(SHOV,7)_" "_STC
 .D RKV(SZHUT,"green",1)
 .S STC=$J(SZHUT,7)_" "_STC
 .D RKV(LITRA,"black",1)
 .S STC=$J(LITRA,7)_" "_STC D S1
 .D KAV
 .W "</tr>",!
 ;
 I 'SSHLN D
 .W "<script>",!
 .W " MsgA('NODATA!')",!
 .W " Back()",!
 .W "</script>",!
 ;
  W "<tr style=""font-weight:bold;background-color:yellow"">"
  S STC=$$TV^%W1DICT("H","TOTALALLCUSTOMERS") D S1
  W " <td>&nbsp;</td>"
  W " <td>"_$$^%W1DICT("TOTALALLCUSTOMERS")_"</td>"
  D RKV(SSHOV,"darkblue",1)
  S STC=$J("",16)
  S STC=$J(SSHOV,7,2)_" "_STC
  D RKV(SSZHUT,"green",1)
  S STC=$J(SSZHUT,7,2)_" "_STC
  D RKV(SLITRA,"black",1)
  S STC=$J(SLITRA,7,2)_" "_STC D S1
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 K @TEMPL
 K @VRM
 Q
 ;
TEMPL S TEMPL=$$^W4MAIN("TEMPL")
 Q
 ;
SETST ;
 S @VRM@(STRING,DT,+$G(M("NOMTD")))=$G(M("HOVA"))_"\"_$G(M("ZHUT"))_"\"_$G(M("ITRA"))
 Q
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
 W "<span dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold;"_$$FONTFM^W3CSS_""">"_LKH_" "_$$H2U^%L1FRM($$LKH^W4L(LKH,$$GL))_"</span><br />",!
 S STC=$$LKH^W4L(LKH,$$GL)_" "_LKH D S1C
 ;
 W "<table dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(12)_""" "
 W " width=""60%"">"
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
 W "<table dir="""_$$^%W1DIR_""" width="""_$$WDTB_"%"">"
 W " <tr style=""font-size:"_$$^W3FSZ(11)_""">"
 W "  <td>"_$$H2U^%L1FRM($$KTVM^W4L(LKH,$$GL))_"</td>",!
 S STC=$$KTVM^W4L(LKH,$$GL) D S1C
 W "  <td>"_$$^%W1DICT("TEL")_" : "_$$TELB^W4L(LKH,$$GL)_"</td>",!
 S STC=$$TELB^W4L(LKH,$$GL)_" : "_$$TV^%W1DICT("H","TEL") D S1C
 W "  <td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("PAGE")_" : "_PG_"</td>",!
 W " </tr>",!
 ;
 W "</table>",!
 W "<br />",!
 ;
 W "<table class=""rep"" dir="""_$$^%W1DIR_""" border=""0"" "
  W " width="""_$$WDTB_"%"" cellspacing=""0"">",!
 W " <tr style=""background-color:"_$$BGCOLOR^W4CSS_";color:white"" >"
 D KAV
 W "  <th>"_$$^%W1DICT("DATE")_"</th>"
 S STC=$$HBR^%L1FRM($$TV^%W1DICT("H","DATE"),8)
 W "  <th>"_$$^%W1DICT("ORDER")_"</th>"
 S STC=$$HBR^%L1FRM($$TV^%W1DICT("H","ORDER"),5)_" : "_STC
 W "  <th>"_$$^%W1DICT("NEKUDOT")_"</th>"
 S STC=$$HBR^%L1FRM($$TV^%W1DICT("H","NEKUDOT"),5)_" : "_STC
 W "  <th>"_$$^%W1DICT("ZHUT")_"</th>"
 S STC=$$HBR^%L1FRM($$TV^%W1DICT("H","ZHUT"),5)_" : "_STC
 W "  <th>"_$$^%W1DICT("ITRA")_"</th>"
 S STC=$$HBR^%L1FRM($$TV^%W1DICT("H","ITRA"),5)_" : "_STC D S1
 W " </tr>",!
 D KAV
 Q
 ;
 ;
RKV(RKV,COLOR,IT) ;
 I $G(COLOR)="" S COLOR="black"
 I 'RKV S RKV=""
 ;;I RKV S RKV=$J(RKV,DR,DR)
 S STYLE=" style=""color:"_COLOR
 I RKV<0 S STYLE=" style=""color:red"
 I $G(IT) S STYLE=STYLE_";font-weight:bold"
 S STYLE=STYLE_""""
 W "<td dir=""LTR"" "_$$^%W1ALIGN_" "_STYLE_" >&nbsp;"_RKV_"&nbsp;</td>"
 Q
 ;
HDSTYLE(STAM) ;
 Q " style=""color:brown;font-weight:bold"""
 ;
MEADL ;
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
 S PRTN=$$^%W1JB
 S DAT1=$$^%L1DC(MEDAT,2)
 S DAT2=$$^%L1DC(ADDAT,2)
 S MESTRING=$TR(MELKH,"-","")
 I MESTRING,MESTRING<1000 S MESTRING=1000
 S ADSTRING=$TR(ADLKH,"-","")
 S:'ADSTRING (ADSTRING,ADLKH)=99999999999
 S DT1=$$^%L1DC(DAT1,4)
 S DT2=$$^%L1DC(DAT2,4)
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
 Q 40 
 ;
WDTB(STAM) ; 
 Q 60 
 ;
PCCSR ; 
 N (JB,%ARG,%REM)
 D ^W4MDPPC Q:'$L($G(PRINT))
 S W4DELAY=""
 D ST^W4HZTH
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
 .S NOMTD="" F  S NOMTD=$O(@VRM@(LKH,DAT,SUGTD,NOMTD)) Q:NOMTD=""  D
 ..S NP="" F  S NP=$O(@VRM@(LKH,DAT,NOMTD,NP)) Q:NP=""  D
 ...N A S A=$G(^(NP)) Q:A=""
 ...S ST=""
 ...S STC=$$^%L1DC(DAT,1) S ST=STC_"*"
 ...S STC=$J(NOMTD,DL) S ST=ST_STC_"*"
 ...S STC=$J($P(A,"\"),DL,2) S ST=ST_STC_"*"
 ...S STC=$J($P(A,"\",2),DL,2) S ST=ST_STC_"*"
 ...S STC=$J($P(A,"\",3),DL,2) S ST=ST_STC_"*"
 ...S STC=$J($P(A,"\",4),DL,2) S ST=ST_STC
 ...S I=I+1,@TMP@("GLOUT",I)=ST
 
 S %W1PCEX("NOHD")=""
 S %W1PCEX("NOHD1")=""
 ;
 D DIVEXC^%W1PC1("W4DLKP","%W1PCEX")
 Q  
 ;
 ; 
ITRA(LK,DT0) ; 
 N GLNKD,N,ITRA,ST,HZ D GLNKD
 S ITRA=0
 N D S D="" F  S D=$O(@GLNKD@(D)) Q:D=""  Q:D>DT0  D
 .S HZ="" F  S HZ=$O(@GLNKD@(D,HZ)) Q:HZ=""  I HZ D
 ..S ST=$G(^(HZ))
 ..S ITRA=ITRA+$P(ST,"*")-$P(ST,"*",2)
 Q ITRA 
 ;
GL() 
 Q $$GL^WLKM 
 ;
GLNKD S GLNKD=$$GL^WLKM_"(STRING,""LKMNKD"")"
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

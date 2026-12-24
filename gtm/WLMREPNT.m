WLMREPNT ; [ 28.09.25 11:52 ] [ 25.09.25 08:32 ] [ 24.09.25 17:14 ] 
 ;--- INPUT - DAT1,DAT2
 ;
 ;           ASONLY = 1 (KOLEL HAZMANOT , 2 -HESB & LAK BILVAD )
 ;           PRATI - ONE CUSTOMER ONLY
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 S SH=0
 S DL=8
 D DR
 ;
 D ^%W1ARG
 D PRM
 ;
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
 I '$D(@VRM) D
 .D FRM(JB,MSDR,MEDAT,ADDAT,MELKH,ADLKH) ;
 ;
 D PC
 Q
 ;
 ;
FRM(JB,MSDR,MEDAT,ADDAT,MELKH,ADLKH) ;
 N (JB,%ARG,%REM,MSDR,MEDAT,ADDAT,MELKH,ADLKH)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D DR
 D PRM
 K @VRM
 ;
 S GL=$$GL
 ;
 S SHS=0,FIN=0
 S SSUMH=0,SSUMZ=0,SUMH=0,SUMZ=0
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
 .D GLNKD(STRING)
 .F DT=DT1:1:DT2 D
 ..S MSD="" F  S MSD=$O(@GLNKD@(DT,MSD)) Q:MSD=""  D
 ...S HZ="" F  S HZ=$O(@GLNKD@(DT,MSD,HZ)) Q:HZ=""  D
 ....K M
 ....S STR=$G(^(HZ))
 ....I FIRST D
 .....S FIRST=0
 .....S M("ZHUT")="",M("HOVA")="",M("NOMTD")=""
 .....S M("ITRA")=$J(ITRA,DR,DR)
 .....D SETST
 ....;
 ....S M("NOMTD")=HZ
 ....S M("HOVA")=$P(STR,"*",1)
 ....S M("ZHUT")=$P(STR,"*",2)
 ....S M("ITRA")=ITRA+M("HOVA")-M("ZHUT"),ITRA=M("ITRA")
 ....D SETST
 ;
 D PUT^%W1PRM("WLMREPNT",1)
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
 ..S MSD="" F  S MSD=$O(@VRM@(LKH,DT,MSD)) Q:MSD=""  D
 ...S NOMTD="" F  S NOMTD=$O(@VRM@(LKH,DT,MSD,NOMTD)) Q:NOMTD=""  D
 ....N A S A=$G(^(NOMTD)) Q:A=""
 ....S SHLN=SHLN+1,SSHLN=SSHLN+1
 ....I SHLN>RSIZE D PAGEBREAK
 ....W "<tr>"
 ....W " <td align=""center"">"_$ZD(DT,"DD.MM.YY")_"</td>"
 ....D RKV(MSD,"black")
 ....D RKV($$MSD1(MSD))
 ....W "<td "
 ....W " onClick=""OnClickTr('"_MSD_"','"_NOMTD_"',this)"" "
 ....W " style=""cursor:pointer"
 ....;;I NOMTD=$$GET^%W1PRM("DLMCUR") W ";border:solid 2px brown"
 ....W """ "
 ....W " >&nbsp;"_NOMTD_"</td>"
 ....D RKV($P(A,"\",1),"darkblue") S SHOV=SHOV+$P(A,"\",1)
 ....D RKV($P(A,"\",2),"green") S SZHUT=SZHUT+$P(A,"\",2)
 ....D RKV($P(A,"\",3),"black") S LITRA=$P(A,"\",3)
 ....W "</tr>",!
 .;---------------------- ITOGO -------
 .W "<tr style=""background-color:yellow;font-weight:bold"">"
 .W " <td>&nbsp;</td>"
 .W " <td>&nbsp;</td>"
 .W " <td>"_$$^%W1DICT("TOTAL")_"</td>"
 .W " <td>&nbsp;</td>"
 .S SSHOV=SSHOV+SHOV
 .S SSZHUT=SSZHUT+SZHUT
 .S SLITRA=SLITRA+LITRA
 .
 .D RKV(SHOV,"darkblue",1)
 .D RKV(SZHUT,"green",1)
 .D RKV(LITRA,"black",1)
 .W "</tr>",!
 ;
 I 'SSHLN D
 .W "<script>",!
 .W " MsgA('NODATA!')",!
 .W " Back()",!
 .W "</script>",!
 ;
  W "<tr style=""font-weight:bold;background-color:yellow"">"
   W " <td>&nbsp;</td>"
   W " <td>&nbsp;</td>"
   W " <td>"_$$^%W1DICT("TOTALALLCUSTOMERS")_"</td>"
   W " <td>&nbsp;</td>"
   D RKV(SSHOV,"darkblue",1)
   D RKV(SSZHUT,"green",1)
   D RKV(SLITRA,"black",1)
  W "</tr>",! 
 W "</table>",!
 W "</div>",!
 K @TEMPL
 ;;K @VRM; ***
 Q
 ;
TEMPL S TEMPL=$$^W4MAIN("TEMPL")
 Q
 ;
SETST ;
 S @VRM@(STRING,DT,MSD,+$G(M("NOMTD")))=$G(M("HOVA"))_"\"_$G(M("ZHUT"))_"\"_$G(M("ITRA"))
 Q
 ;
PAGEBREAK ;
 W "</table>",!
 W "<p style=""page-break-before:always"">",!
 S PG=PG+1
 D KOT(LKH)
 S SHLN=0
 Q
 ;
 ;
KOT(LKH) ;
 I $G(%ARG("MELKH")),$G(%ARG("MELKH"))=$G(%ARG("ADLKH")) D DIVEX(LKH)
 W "<span dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold;"_$$FONTFM^W3CSS_""">"_LKH_" "_$$H2U^%L1FRM($$LKH(LKH))_"</span><br />",!
 ;
 W "<table dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(12)_""" "
 W " width=""60%"">"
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
 W "<table dir="""_$$^%W1DIR_""" width="""_$$WDTB_"%"">"
 W " <tr style=""font-size:"_$$^W3FSZ(11)_""">"
 W "  <td>"_$$^%W1DICT("TEL")_" : "_$$TEL(LKH)_"</td>",!
 W "  <td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("PAGE")_" : "_PG_"</td>",!
 W " </tr>",!
 ;
 W "</table>",!
 W "<br />",!
 ;
 W "<table class=""rep"" dir="""_$$^%W1DIR_""" border=""0"" "
  W " width="""_$$WDTB_"%"" cellspacing=""0"">",!
 W " <tr style=""background-color:"_$$BGCOLOR^W4CSS_";color:white"" >"
 W "  <th>"_$$^%W1DICT("DATE")_"</th>"
 W "  <th>"_$$^%W1DICT("SNIF")_"</th>"
 W "  <th>"_$$^%W1DICT("RESTNAME")_"</th>"
 W "  <th>"_$$^%W1DICT("ORDER")_"</th>"
 W "  <th>"_$$^%W1DICT("NEKUDOT")_"</th>"
 W "  <th>"_$$^%W1DICT("ZHUT")_"</th>"
 W "  <th>"_$$^%W1DICT("ITRA")_"</th>"
 W " </tr>",!
 Q
 ;
 ;
RKV(RKV,COLOR,IT) ;
 I $G(COLOR)="" S COLOR="black"
 I RKV?."-".N."."1N.N,RKV=0 S RKV=""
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
 S VRM=$$^W4MAIN("VRM")
 D TEMPL
 S PRTN=$$^%W1JB
 S DAT1=$$^%L1DC(MEDAT,2)
 S DAT2=$$^%L1DC(ADDAT,2)
 I '$G(MELKH) S MELKH=1000
 I '$G(ADLKH) S ADLKH=9999999999
 S MESTRING=$TR(MELKH,"-","")
 I MESTRING,MESTRING<1000 S MESTRING=1000
 S ADSTRING=$TR(ADLKH,"-","")
 S:'ADSTRING ADSTRING=99999999999
 S DT1=$$^%L1DC(DAT1,4)
 S DT2=$$^%L1DC(DAT2,4)
 Q
 ;
WD(STAM) ; 
 Q 40 
 ;
WDTB(STAM) ; 
 Q 60 
 ;
DR S DR=1 
 Q 
 ;
 ;
DIVEX(LKH) ; 
 N I,HD,DAT,SUGTD,NOMTD,NP,ST,%W1PCEX
 N TMP S TMP=$$^%W1GLPRM K @TMP
 ;
 S HD="dxzi*zekf*daeg*dcerz mekq*dcerz 'qn*jnqn beq*jix`z"
 S HD=$$INVD^%L1FRM(HD,"*","*")
 S @TMP@("GLOUT",1)=HD
 S I=1
 ;
 S DAT="" F  S DAT=$O(@VRM@(LKH,DAT)) Q:DAT=""  D
 .S MSD="" F  S MSD=$O(@VRM@(LKH,DAT,MSD)) Q:MSD=""  D
 ..S NOMTD="" F  S NOMTD=$O(@VRM@(LKH,DAT,MSD,NOMTD)) Q:NOMTD=""  D
 ...S NP="" F  S NP=$O(@VRM@(LKH,DAT,MSD,NOMTD,NP)) Q:NP=""  D
 ....N A S A=$G(^(NP)) Q:A=""
 ....S ST=""
 ....S STC=$$^%L1DC(DAT,1) S ST=STC_"*"
 ....S STC=$J(NOMTD,DL) S ST=ST_STC_"*"
 ....S STC=$J($P(A,"\"),DL,2) S ST=ST_STC_"*"
 ....S STC=$J($P(A,"\",2),DL,2) S ST=ST_STC_"*"
 ....S STC=$J($P(A,"\",3),DL,2) S ST=ST_STC_"*"
 ....S STC=$J($P(A,"\",4),DL,2) S ST=ST_STC
 ....S I=I+1,@TMP@("GLOUT",I)=ST
 
 S %W1PCEX("NOHD")=""
 S %W1PCEX("NOHD1")=""
 ;
 D DIVEXC^%W1PC1("W4DLKP","%W1PCEX")
 Q  
 ;
 ; 
ITRA(LK,DT0) ; 
 N (JB,%ARG,LK,DT0,MSDR)
 D GLNKD(LK)
 S ITRA=0
 N D S D="" F  S D=$O(@GLNKD@(D)) Q:D=""  Q:D>DT0  D
 .S MSD="" F  S MSD=$O(@GLNKD@(D,MSD)) Q:MSD=""  I MSD D
 ..S HZ="" F  S HZ=$O(@GLNKD@(D,MSD,HZ)) Q:HZ=""  I HZ D
 ...S ST=$G(^(HZ))
 ...S ITRA=ITRA+$P(ST,"*")-$P(ST,"*",2)
 Q ITRA 
 ;
GL() 
 Q "^|$$^W3MAIN|WLKMNET(MSDR)"
 ;
GLNKD(STRING) S GLNKD="^|$$^W3MAIN|WLKMNET(MSDR,"""_STRING_""",""LKMNKD"")"
 Q
 ;
TEL(LKH) ; 
 N TEL S TEL=$$GETL^W3ANSLKM(LKH,"TEL")
 I TEL="" S TEL=$$GETL^W3ANSLKM(LKH,"PELE")
 Q TEL 
 ;
LKH(LKH) 
 Q $$GETL^W3ANSLKM(LKH,"LKMNAME")
 ;
MSD1(MSD) ; 
 Q $$H2U^%L1FRM($$MSD^W3R(MSD))
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

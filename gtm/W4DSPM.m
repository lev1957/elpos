W4DSPM ; [ 12.05.17 16:04 ] [ 01.04.17 13:05 ] [ 28.02.17 18:37 ] 
 ;--- INPUT - DAT1,DAT2
 ;
 ;           ASONLY = 1 (KOLEL HAZMANOT , 2 -HESB & LAK BILVAD )
 ;           PRATI - ONE CUSTOMER ONLY
 N (JB,%ARG,%REM)
 ;
 D ^%W1ARG
 ;
 I $G(ADSPK)="" S ADSPK=9999999999
 ;
 S MEDAT=$G(%ARG("MEDAT"))
 S ADDAT=$G(%ARG("ADDAT"))
 ;
 D DIVBUT
 ;
 D FRM^W4DSPP(JB,MEDAT,ADDAT,$G(MESPK),$G(ADSPK))
 D RIKUZ
 D PC
 S DIVDOWN=""
 D DIVBUT
 W "<br><br>",!
 K @VRM
 Q
 ;
 ;
RIKUZ ;
 D ^%W1PCVRM
 D VRM1 K @VRM1
 ;
 N SPK,DAT,SUGTD,NOMTD,NP,SUG,SUMTD
 S SPK="" F IL=1:1 S SPK=$O(@VRM@(SPK)) Q:SPK=""  D
 .S DAT="" F  S DAT=$O(@VRM@(SPK,DAT)) Q:DAT=""  D
 ..S SUGTD="" F  S SUGTD=$O(@VRM@(SPK,DAT,SUGTD)) Q:SUGTD=""  D
 ...S NOMTD="" F  S NOMTD=$O(@VRM@(SPK,DAT,SUGTD,NOMTD)) Q:NOMTD=""  D
 ....S NP="" F  S NP=$O(@VRM@(SPK,DAT,SUGTD,NOMTD,NP)) Q:NP=""  D
 .....N A S A=$G(^(NP))
 .....S SUG="?"
 .....S SUMTD=$P(A,"\")
 .....S SUMHV=$P(A,"\",2)
 .....I SUGTD=0 S SUG=0
 .....I SUGTD=2 S SUG=1
 .....I SUGTD=3 S SUG=4
 .....I SUGTD=4 S SUG=2
 .....I SUGTD=5 S SUG=2
 .....I SUGTD=6 S SUG=3
 .....I SUGTD=7 S SUG=3
 .....S IND=SPK
 .....I $$SORT S IND=$$^W4ABCIND(SPK,$$SPK^W4L(SPK))
 .....S @VRM1@(IND)=SPK
 .....S @VRM1@(IND,SUG)=$G(@VRM1@(IND,SUG))+SUMTD
 ;
 D FRMTMPREP
 Q ;
 ;
 ;
PC ;
 W "<div align=""center"">",!
 D PCPRM^W4DMANY("W4DSPMR")
 ;
 D DIVEXC^%W1PC1("W4DSPMR","%W1FREPX")
 ;
 S IL=0,PG=1,RSIZE=33,SHLN=3,SSHLN=0
 S (SITRA0,SSKUP,SSHSBY,SSCB,SSTZ)=0
 D KOT
 ;
 S IND="" F  S IND=$O(@VRM1@(IND)) Q:IND=""  D
 .S SPK=$G(^(IND))
 .S SHLN=SHLN+1,SSHLN=SSHLN+1
 .I SHLN>RSIZE D PAGEBREAK
 .W "<tr style=""cursor:pointer"" onClick=""OnClickTr('"_SPK_"')"" >"
 .W " <td "
 .I SPK=$$GET^%W1PRM("DSPMCUR") W " style=""border:solid 2px brown"" "
 .W ">&nbsp;"_SPK_"&nbsp;</td>"
 .W " <td>&nbsp;"_$$H2U^%L1FRM($$NAME^W4SPK(SPK))_"&nbsp;</td>"
 .N ITRA0,SKUP,SHSBY,SCB,ITRA
 .S ITRA0=$G(@VRM1@(IND,0))
 .S SITRA0=SITRA0+ITRA0
 .S SKUP=$G(@VRM1@(IND,1))
 .S SSKUP=SSKUP+SKUP
 .S SHSBY=$G(@VRM1@(IND,2))
 .S SSHSBY=SSHSBY+SHSBY
 .S STZ=$G(@VRM1@(IND,3))
 .S SSTZ=SSTZ+STZ
 .S SCB=$G(@VRM1@(IND,4))
 .S SSCB=SSCB+SCB
 .S ITRA=ITRA0+SKUP+SHSBY-STZ-SCB
 .
 .D RKV(ITRA0)
 .D RKV(SKUP,"darkblue")
 .D RKV(SHSBY,"darkblue")
 .D RKV(STZ,"red")
 .D RKV(SCB,"darkgreen")
 .D RKV(ITRA)
 .
 .W "</tr>",!
 ;
 W "<tr style=""background-color:yellow;font-weight:bold"">",!
 W " <td>"_$$^%W1DICT("TOTAL")_"</td>",!
 W " <td>&nbsp;</td>",!
 D RKV(SITRA0,"darkblue",1)
 D RKV(SSKUP,"darkblue",1)
 D RKV(SSHSBY,"darkblue",1)
 D RKV(SSTZ,"red",1)
 D RKV(SSCB,"green",1)
 S SITRA=SITRA0+SSKUP+SSHSBY-SSTZ-SSCB
 D RKV(SITRA,"darkblue",1)
 W "</tr>",!
 W "</table>",!
 ;
 I 'SSHLN D
 .W "<script>",!
 .W " MsgA('NODATA!')"
 .W "</script>",!
 ;
 W "</div>",!
 ;
 Q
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
 W "<table dir="""_$$^%W1DIR_""" width=""80%"" "
  W " style=""font-size:"_$$^W3FSZ(12)_";color:black"" "
 W ">"
 ;
 W " <tr>"
 W "  <td>"_$$^%W1DICT("PAGE")_" : <span "_$$HDSTYLE_">"_PG_"</span></td>",!
 W " </tr>",!
 ;
 W " <tr>"
 W "  <td>"_$$^%W1DICT("MESPK")_"</td>",!
 W "  <td "_$$HDSTYLE_">"_$G(MESPK)_"</td>",!
 W "  <td>"_$$^%W1DICT("ADSPK")_"</td>",!
 W "  <td "_$$HDSTYLE_">"_$G(ADSPK)_"</td>",!
 W "  <td>&nbsp;</td>",!
 W " </tr>",!
 ;
 W " <tr>"
 W "  <td>"_$$^%W1DICT("MEDATE")_"</td>",!
 W "  <td "_$$HDSTYLE_">"_$G(MEDAT)_"</td>",!
 W "  <td>"_$$^%W1DICT("ADDATE")_"</td>",!
 W "  <td "_$$HDSTYLE_">"_$G(ADDAT)_"</td>",!
 W "  <td>&nbsp;</td>",!
 W " </tr>",!
 W "</table>",!
 ;
 W "<br />",!
 ;
 W "<table dir="""_$$^%W1DIR_""" class=""rep"" border=""0"" width=""80%"" cellspacing=""0"">",!
 W " <tr style=""background-color:"_$$BGCOLOR^W4CSS_";color:white"" >"
 W "  <th>"_$$^%W1DICT("SUPPLNUMBER")_"</th>"
 W "  <th>"_$$^%W1DICT("SUPPLNAME")_"</th>"
 W "  <th>"_$$^%W1DICT("ITRA0")_"</th>"
 I '$$^W4LKH D
 .W "  <th>"_$$^%W1DICT("BUINGSUM")_"</th>"
 .W "  <th>"_$$^%W1DICT("ARMINVOICESUM")_"</th>"
 I $$^W4LKH D
 .W "  <th>"_$$^%W1DICT("AUTOINVOICES")_"</th>"
 .W "  <th>"_$$^%W1DICT("OTHERINVOICES")_"</th>"
 W "  <th>"_$$^%W1DICT("DEBINVOICES")_"</th>"
 W "  <th>"_$$^%W1DICT("PAYMENTS")_"</th>"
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
 ;
VRM1 ;
 S VRM1=$$^W4MAIN("VRM1")
 Q
 ;
HDSTYLE(STAM) ;
 Q " style=""color:brown;font-weight:bold"""
 ;
DIVBUT ;
 W "<div id=""divbut"" dir="""_$$^%W1DIR_""" align=""center"">"
 W "<br />",!
 W "<table width=""50%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td>"
    I '$D(DIVDOWN) D
    .W $$^%W1DICT("ABCSORT")_"&nbsp;"
    .W " <input type=""checkbox"" id=""Sort"" "
    .  I $$SORT W " checked=""checked"" "
    .  W " onClick=""Sort()"" "
    .W " >"
    ;
    I $D(DIVDOWN) W "&nbsp;"
   W "</td>",!
   ;
   W " <td>"
    D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:green",",,,100")
   W "</td>"
   ;
   W "<td>&nbsp;</td>"
   ;
   W "<td>"
    D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W " </td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
FRMTMPREP ;
 D TMPREP K @TMPREP
 ;
 N IND,SPK,I,ST,ITRA0,SKUP,SHSBY,STZ,SCB,ITRA S I=0
 ;
 S IND="" F  S IND=$O(@VRM1@(IND)) Q:IND=""  D
 .S SPK=$G(^(IND)) I SPK="" S SPK=IND
 .Q:'SPK
 .S ST=SPK_"\"_$$SPK^W4L(SPK)
 .S ITRA0=$G(@VRM1@(IND,0))
 .S SKUP=$G(@VRM1@(IND,1))
 .S SHSBY=$G(@VRM1@(IND,2))
 .S STZ=$G(@VRM1@(IND,3))
 .S SCB=$G(@VRM1@(IND,4))
 .I 'SKUP,'SHSBY,'STZ,'SCB Q
 .S ST=ST_"\"_ITRA0
 .S ST=ST_"\"_SKUP
 .S ST=ST_"\"_SHSBY
 .S ST=ST_"\"_STZ
 .S ST=ST_"\"_SCB
 .S ITRA=ITRA0+SKUP+SHSBY-STZ-SCB
 .S ST=ST_"\"_ITRA
 .S I=I+1
 .S @TMPREP@("G",I)=ST
 Q
 ;
TMPREP ;
 S TMPREP=$$^W4MAIN("TMPREP")
 Q
 ;
SORT(STAM) ; 
 Q $G(%ARG("SORT")) 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

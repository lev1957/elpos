W4TELMZV ; [ 02.05.18 10:55 ] [ 15.04.18 14:41 ] [ 20.02.18 17:04 ] 
 N (JB,%ARG,%REM)
 D TODT
 ;
 D FRMSHOW0^W4HZGSH
 D FRMSHOW^W4HZGSH
 ;
 D SZ
 ;
 N OPORD S OPORD="QNOPENORDERS"
 I PRMSL S OPORD="QNOPENDLVORDERS"
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 W "<span style=""font-size:"_$$^W3FSZ(16)_""">"
  W $$^%W1DICT("RESTSTATUS",$ZD($H,"DD.MM.YY")_"<>"_$ZD($H,"24:60"))
 W "</span>",!
 W "<br><br>",!
 ;
 W " <table>"
  W "<tr>"
   W "<td style=""font-weight:bold"">"_$$^%W1DICT(OPORD)_"</td><td>"_$$RKV(QNORD)_"</td>"
  W "</tr>",!
  ; 
  W "<tr>" 
   W "<td>"_$$^%W1DICT("TOSUM")_"</td><td>"_$$RKV($J(SSUM,2,2))_"</td>"
  W "</tr>",!
 ;
 I 'PRMSL D
 .W "<tr>"
 . W "<td>"_$$^%W1DICT("GUESTSQN")_"</td><td>"_$$RKV(SSOAD)_"</td>"
 .W "</tr>",! 
 .
 .W "<tr>"
 . W "<td>"_$$^%W1DICT("AVMSD")_"</td><td>"_$$RKV($J(AVRG,2,2))_"</td>"
 .W "</tr>",!
 ;
 I PRMSL D TRSP
 ;
 N CLORD S CLORD="QNCLOSEORDERS"
 I PRMSL S CLORD="QNCLOSEDLVORDERS"
 ;
 D TRSP
 ;
 W "<tr>"
  W "<td style=""font-weight:bold"" >"_$$^%W1DICT(CLORD)_"</td><td>"_$$RKV(QNORDS)_"</td>"
 W "</tr>",!
 W "<tr>"
  W "<td>"_$$^%W1DICT("TOSUM")_"</td><td>"_$$RKV($J(SSUMS,2,2))_"</td>"
 W "</tr>",!
 ;
 I 'PRMSL D
 .W "<tr>" 
 . W "<td>"_$$^%W1DICT("GUESTSQN")_"</td><td>"_$$RKV(SSOADS)_"</td>"
 .W "</tr>",!
 .W "<tr>"
 . W "<td>"_$$^%W1DICT("AVMSD")_"</td><td>"_$$RKV($J(AVRGS,2,2))_"</td>"
 .W "</tr>",!
 ;
 I 'PRMSL,SSSOAD+SSSOADS D
 .D TRSP
 .W "<tr>"
 .I 'PRMSL D
 .. W "<td style=""font-weight:bold"">"_$$^%W1DICT("TOTMANY")_"</td>"
 .. W "<td> "_$$RKV($J(SSSUM+SSSUMS,2,2),"brown")_"</td>"
 .;
 .I PRMSL D
 .. W "<td style=""font-weight:bold"">"_$$^%W1DICT("TOTCLORDERS")_"</td>"
 .. W "<td>"_$$RKV($J(SSSUMS,2,2),"brown")_"</td>"
 .;
 .W "</tr>",!
 .
 .W "<tr>"
 . W "<td style=""font-weight:bold"">"_$$^%W1DICT("TOTAVMSD")_"</td>"
 . W "<td>"_$$RKV($J((SSSUM+SSSUMS)/(SSSOAD+SSSOADS),2,2),"brown")_"</td>"
 .W "</tr>",!
 .
 D TRSP
 D SZ0
 ;
 W "<tr>"
  W "<td style=""font-weight:bold"">"_$$^%W1DICT("TOTALPREV")_"</td>"
  W "<td>"_$$RKV($J(TOT0,2,2),"brown")_"</td>"
 W "</tr>",!
 ;
 D TRSP
 ;
 W "<tr>"
  W "<td style=""font-weight:bold"">"_$$^%W1DICT("TOTALMM")_"</td>"
  W "<td>"_$$RKV($J(TOTM+SSSUM+SSUMS,2,2),"brown")_"</td>"
 W "</tr>",!
 ;
 W "<tr>"
  W "<td style=""font-weight:bold"">"_$$^%W1DICT("TOTALMMC")_"</td>"
  W "<td>"_$$RKV($J(TOTM+SSUMS,2,2),"brown")_"</td>"
 W "</tr>",!
 ;
 W "<tr><td>&nbsp;</td></tr>",!
 W "<tr>"
  W "<td style=""font-weight:bold"">"_$$^%W1DICT("TOTALMM0")_"</td>"
  W "<td>"_$$RKV($J(TOTM0,2,2),"brown")_"</td>"
 W "</tr>",!
 ;
 W "</table>",!
 W "<br><br>",!
 D ^W4BCK
 W "</div>",!
 Q
 ;
 ;
RKV(RKV,COLOR) ;
 I $G(COLOR)="" S COLOR="green"
 Q "&nbsp;&nbsp;<span style=""color:"_COLOR_";font-weight:bold"">"_RKV_"</span>"
 ;
TRSP ;
 W "<tr>"
  W "<td>&nbsp;</td><td>&nbsp;</td>"
 W "</tr>",!
 Q
 ;
SZ ;
 S TOTM=0
 D TODT
 S DAT=$ZD(TODT,"DDMMYY")
 S DT1=$$^%L1DC("01"_$E(DAT,3,6),3)
 K SZ
 D PREP^W4Z(DT1,TODT-1)
 D KILLS^W4Z
 S TOTM=$G(SZ("A"))+$G(SZ("H"))
 ;
 S TOTM0=0
 S DAT=$ZD(TODT,"DDMMYY")
 N DT01,DT02
 S DT02=$TR($$^%L1DC("01"_$E(DAT,3,6),"1-1"),"./","")
 S DT01="01"_$E(DT02,3,6)
 K SZ
 D PREP^W4Z(DT01,DT02)
 D KILLS^W4Z
 S TOTM0=$G(SZ("A"))+$G(SZ("H"))
 Q
 ;
SZ0 ;
 S TOT0=0
 D TODT
 N DT S DT=$O(@$$^W4GL("Z")@(TODT),-1) Q:DT=""
 K SZ
 D PREP^W4Z(DT,DT)
 D KILLS^W4Z
 S TOT0=$G(SZ("A"))+$G(SZ("H"))
 Q
 ;
TODT ; 
 S TODT=$$^W4DZ
 I $G(%ARG("DAT")) S TODT=$$^%L1DC(%ARG("DAT"),3)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

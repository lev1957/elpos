W4SITE ; [ 21.07.19 12:04 ] [ 19.07.19 19:42 ] [ 17.07.19 13:22 ] 
 D DIR
 W "<div align=""center"" dir="""_DIR_""">",!
 D MAIN
 D ABOUTUS
 D CONTACTUS
 D CLIENTS
 W "</div>",!
 Q
 ;
DIR ;
 S DIR="RTL"
 Q
 ;
MAIN ;
 N DIR D DIR
 S COLOR=$$COLORTX
 ;
 S TOP=120
 I $$TABLET S TOP=300
 ;
 N HG S HG=65
 I $$TABLET S HG=30
 S WD=70
 I $$TABLET S WD=90
 ;
 W "<div align=""center"" dir="""_DIR_""">",!
  W "<img src=""w4elpos.jpg"" style=""position:absolute;top:"_TOP_"px;width:"_WD_"%;left:"_(100-WD\2)_"%;height:"_HG_"%""/>"
 W "<div>",!
 ;
 S PD=10 I $$TABLET S PD=$$PD
 D OPTABLE(10,PD)
 W "<tr>",!
  I '$$TABLET D
  .W "<td style=""width:30%;color:"_COLOR_";font-size:"_($$FSIZE+14)_"pt;font-family:Courier;font-weight:bold"">"
  . W "<img src=""w4levonln.png"" width=""180px"" height=""60px"" >"
  .W "</td>"
  .W "<td width=""20%"">&nbsp;</td>"
  ;
  D TDKOT(12,"#C2",COLOR,"ABOUTUS")
  D TDKOT(12,"#C3",COLOR,"CONTACTUS")
  D TDKOT(20,"#C4",COLOR,"OURCLIENTS")
 W "   </tr>",!
 W "   </table>",!
 ;
 S TOP=HG+$S($$TABLET:20,1:14)
 S PD=10 I $$TABLET S PD=$$PD
 ;
 D OPTABLE(TOP_"%",PD)
 S FSIZE=$$FSIZE+$S($$TABLET:120,1:48)
 ;
 W "<tr>",!
  W "<td style=""color:"_COLOR_";font-size:"_FSIZE_"pt;font-family:Arial;font-weight:bold;text-align:center"">"
   W $$H2U^%L1FRM("q e t l `")
  W "</td>"
 W "</tr>"
 ;
 W "<tr>"
  W "<td style=""color:"_COLOR_";font-size:"_($$FSIZE+2)_"pt;font-family:Arial;font-weight:bold;text-align:center"">"
   W $$H2U^%L1FRM("lke` igelyne zecrqn ledipl zkxrn")
  W "</td>"
 W "</tr>",! 
 W "</table>",!
 Q
 ;
TDKOT(WD,HRF,COLOR,NM)
 W "<td width="""_WD_"%"">"
  N FSIZE S FSIZE=$$FSIZE+2
  W "<a href="""_HRF_""" style=""color:"_COLOR_";font-size:"_FSIZE_"pt"">"_$$^%W1DICT(NM)_"</a>"
  W $$NBSP^%L1FRM(4)
 W "</td>",!
 Q
 ;
 ;
ABOUTUS ;
 D DIR
 N TOP S TOP=900
 I $$TABLET S TOP=2000
 ;
 D KOT("ABOUTUS",TOP,"C2")
 ;
 S TOP=TOP+$S($$TABLET:250,1:150)
 ;
 D OPTABLE(TOP)
 W "<tr>" 
  W "<td style=""background-color:white;width:60%;font-size:"_$$FSIZE_"pt""> "
   W "<br>",!
   N SITE1 S SITE1=$S($$TABLET:"W4SITE1T",1:"W4SITE1")
   D TX(SITE1)
  W "</td>"
  I '$$TABLET D
  . W "<td align=""center"" valign=""top"">"
  . W "<img src=""w4elpos1.jpg"" width=""90%"" height=""80%"">"
  .W "</td>"
 W "</table>",!
 Q
 ;
 ;
CLIENTS ;
 N TOP S TOP=2900
 I $$TABLET S TOP=6800
 D DIR
 D KOT("OURCLIENTS",TOP,"C4")
 ;
 S TOP=TOP+150
 ;
 D OPTABLE(TOP)
  F I=1:1 Q:'$D(^[$$^W3MAIN]SHP("W4SITEC"_I))  D
   .W "<tr>"
   .W "<td align=""center"">"
   .N WD S WD=60 I $$TABLET S WD=90
   . W "<img src=""w4sitec"_I_".jpg"" width="""_WD_"%"" >"
   .W "</td>"
   .W "</tr>"
   .
   .W "<tr>"
   . W "<td style=""text-align:center"">"
   . W "<br>",!
   . S A=$G(^[$$^W3MAIN]SHP("W4SITEC"_I,1))
   . W "<span style=""font-size:"_($$FSIZE+6)_"pt;color:"_$$COLORTX_""">"
   .  D TX1(A)
   . W "</span><br>",!
   . S A=$G(^[$$^W3MAIN]SHP("W4SITEC"_I,2))
   . W "<span style=""font-size:"_($$FSIZE-2)_"pt;color:"_$$COLORTX_""">"
   .  D TX1(A)
   . W "</span>",!
   . W "</td>"
   .W "</tr>",!
   .W "<tr>"
   . W "<td>"
   .  W "<br>"
   .  W "<hr>",!
   .  W "<br><br>"
   . W "</td>"
   .W "</tr>",!
  ;
 W "</table>",!
 ;
 Q
 ;
 ;
CONTACTUS ;
 D DIR
 N TOP S TOP=2100
 I $$TABLET S TOP=5200
 ;
 D KOT("CONTACTUS",TOP,"C3")
 ;
 S TOP=TOP+$S($$TABLET:250,1:150)
 W "<div align=""center"" dir="""_DIR_""" style=""position:absolute;top:"_TOP_"px;width:98%;color:black"" >",!
 W "<table cellpadding="_$$PD_" dir="""_DIR_""" align=""center"" width=""100%"" height=""90%"" >",!
 ;
 W "<tr>" 
  W "<td style=""background-color:white;color:black;width:60%;font-size:"_$$FSIZE_"pt""> "
   W "<br>",!
   D TX("W4SITETEL")
   W $$SM,$$^%W1DICT("EMAIL")
   W "<a href=""mailto:lev1957@gmail.com"">"
    W " lev1957@gmail.com</a>"
   W "</a>"
   W "<br><br><br>",!
  W "</td>"
  ;
  I '$$TABLET D
  .W "<td align=""center"" valign=""top"">"
  . W "<img src=""w4contactus.png"" width=""92%"" height=""100%"">"
  .W "</td>"
  W "</tr>"
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
TX(REF) ;
 N I F I=1:1 Q:'$D(^[$$^W3MAIN]SHP(REF,I))  S A=$G(^(I)) D TX1(A)
 Q
 ;
TX1(A) ;
 S A=$$RPL^%L1FRM(A,";",",")
 ;S A=$$INVH^%L1FRM(A)
 S A=$$H2U^%L1FRM(A)
 S A=$$RPL^%L1FRM(A,"<N>","&nbsp;")
 S A=$$RPL^%L1FRM(A,"<S1>","<span>")
 S A=$$RPL^%L1FRM(A,"<S2>","</span>")
 I A["LEV1957@GMAIL.COM" S A=$$FUNC^%LCASE(A)
 W $$SM
 W A,"<br>",!
 Q
 ;
COLORTX(STAM) ;
 Q "orange"
 ;
KOT(NM,TOP,TO) ;
 W "<div align=""center"" style=""position:absolute;top:"_TOP_";left:0;width:98%"" >",!
  W "<a name="""_TO_""">",!
  W "<hr>"
  W "<span style=""font-size:"_($$FSIZE+34)_"pt;color:"_$$COLORTX_""">"_$$^%W1DICT(NM)_"</span>",!
 W "</div>",!
 Q
 ;
TABLET(STAM) ;
 Q $G(%ARG("TABLET")) 
 ;
FSIZE(STAM) ;
 I $$TABLET Q 55
 Q 14
 ;
OPTABLE(TOP,PD) ;
 I TOP'["%" S TOP=TOP_"px"
 I '$G(PD) S PD=$$PD
 N LF S LF=0
 I $$TABLET S LF=50
 W "<table cellpadding="""_PD_""" dir="""_DIR_""" style=""zIndex:100;width:95%;position:absolute;top:"_TOP_";left:"_LF_""">",!
 Q
 ;
PD(STAM) ;
 I $$TABLET Q 60
 Q 0  ;30
 ;
SM(STAM) ;
 I '$$TABLET W $$NBSP^%L1FRM(5)
 Q ""
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

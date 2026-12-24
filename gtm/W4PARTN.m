W4PARTN(PAR,DAT1,DAT2) ; [ 17.05.20 07:56 ] [ 22.03.16 20:54 ] [ 30.12.15 18:44 ] 
 N (JB,%ARG,%REM,PAR,DAT1,DAT2)
 I $G(PAR)="" D  Q
 .W "<script>",!
 . W "MsgA(""ITEMCODENOTDEFINED"")",!
 . W "Back()",!
 .W "</script>",!
PC ;
 I $G(DAT2)?.P S DAT2=$ZD($H,"DD.MM.YY")
 I $G(DAT1)?.P D
 .S DAT1="01.01."_$P(DAT2,".",3)
 ;
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 ;
 I 'DT1!($TR(DAT1,"./","")'?6N) D  Q
 .W "<div align=""center"">",!
 .W "<br>",!
 .D KOTPAR
 .W "<br>",!
 .W "<table dir="""_$$^%W1DIR_""">",!
 .W " <tr>"
 .W " <td>"_$$^%W1DICT("MEDATE")_"</td>"
 .W " <td dir=""LTR"">" D ^%W1DAT("MEDAT") W "</td>"
 .W " <td width=""10%"">&nbsp;</td>"
 .W " <td>"_$$^%W1DICT("ADDATE")_"</td>"
 .W " <td style=""font-weight:bold"">"_DAT2_"</td>"
 .W " <td width=""10%"">&nbsp;</td>"
 .W " <td>"
 .   D ROUNDBUT^%W1JS("Show",$$^%W1DICT("SHOW"),"Show('"_DAT2_"')","color:green",",,,80")
 .  W "</td>"
 .  W "<td>&nbsp;</td>"
 .  W "<td>"
 .   D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,80")
 .  W " </td>"
 .W " </tr>"
 .W "</table>",!
 .W "</div>",!
 ;
 S W4MLY=$$^W4GL("W4MLY")
 ;
 D DIVBUT
 ;
 W "<div align=""center"">",!
 S IL=0,PG=1,RSIZE=33,SHLN=0,SSHLN=0
 S (SINP,SOUT,SBACK,ITRA)=0
 ;
 D KOT(PAR) S SHLN=SHLN+3
 ;
 S ITRA0=$$^W4GETMLY(PAR,DT1-1)
 ;
 W "<tr>"
 W " <td>&nbsp;</td>"
 W " <td style=""font-weight:bold"">"_$$^%W1DICT("ITRA0")_"</td>"
 W " <td>&nbsp;</td>"
 W " <td>&nbsp;</td>"
 W " <td>&nbsp;</td>"
 W " <td>&nbsp;</td>"
 W " <td>&nbsp;</td>"
 N RED S RED="" I ITRA0<0 S RED=";color:red"
 W "  <td dir=""LTR"" align=""right"" style=""font-weight:bold"_RED_""">"_$J(ITRA0,2,2)_"</td>",!
 W "</tr>"
 ;
 F DT=DT1:1:DT2  D
 .S IO="" F  S IO=$O(@W4MLY@(DT,PAR,IO)) Q:IO=""  D
 ..S ORG="" F  S ORG=$O(@W4MLY@(DT,PAR,IO,ORG)) Q:ORG=""  D
 ...S SUGTD="" F  S SUGTD=$O(@W4MLY@(DT,PAR,IO,ORG,SUGTD)) Q:SUGTD=""  D
 ....S NOMTD="" F  S NOMTD=$O(@W4MLY@(DT,PAR,IO,ORG,SUGTD,NOMTD)) Q:NOMTD=""  D
 .....N QN S QN=$G(^(NOMTD)) Q:'QN
 .....S SUGTD1=$$SUGTD(SUGTD,NOMTD)
 .....S NOMTD1=$$NOMD(NOMTD,IO,SUGTD)
 .....S SHLN=SHLN+1,SSHLN=SSHLN+1
 .....I SHLN>RSIZE D PAGEBREAK
 .....S PRM=PAR_"n"_ORG_"n"_SUGTD1_"n"_NOMTD1_"n"_DT
 .....W "<tr onClick=""OnClickTr('"_PRM_"')"""
 .....W " style=""cursor:pointer"
 .....I $$IDK(SUGTD) W ";font-weight:bold"
 .....W """"
 .....W " >"
 .....W " <td align=""center"">"_$$^%L1DC(DT,1)_"</td>"
 .....
 .....W " <td>&nbsp;"
 .....W $$H2U^%L1FRM($$NAMEDOC(SUGTD1))
 .....;;I $$IDK(SUGTD) W "</span>"
 .....W "</td>"
 .....
 .....W "<td id="""_PAR_"n"_ORG_"n"_SUGTD1_"n"_NOMTD1_"n"""
 .....I PRM=$$GET^%W1PRM("DPARCUR") W " style=""border:solid 2px brown"""
 .....W " >&nbsp;"_NOMTD1_"</td>"
 .....
 .....W "<td>"_$$ORG(ORG,IO)_"</td>",!
 .....
 .....S (INP,OUT,BACK)=""
 .....I IO="O" S OUT=QN
 .....I IO="I",'$$TZ(SUGTD) S INP=QN
 .....I IO="I",$$TZ(SUGTD) S BACK=QN
 .....
 .....D RKV(INP,"darkblue") S SINP=SINP+INP
 .....
 .....D RKV(BACK,"red") S SBACK=SBACK+BACK
 .....
 .....D RKV(OUT,"green") S SOUT=SOUT+OUT
 .....S ITRA=ITRA0+INP-BACK-OUT
 .....
 .....D RKV(ITRA,"black") S ITRA0=ITRA
 .....W "</tr>",!
 ;
 ;---------------------- ITOGO -------
 W "<tr style=""background-color:yellow;font-weight:bold"">"
 W " <td>"_$$^%W1DICT("TOTAL")_"</td>"
 W " <td>&nbsp;</td>"
 W " <td>&nbsp;</td>"
 W " <td>&nbsp;</td>"
 D RKV(SINP,"darkblue",1)
 D RKV(SBACK,"red",1)
 D RKV(SOUT,"green",1)
 D RKV($J($G(ITRA),2,2),"black",1)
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
 Q
 ;
 ;
DIVBUT ;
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
 Q
 ;
 ;
NAMEDOC(SUGTD) ;
 I SUGTD="ORD" Q "migelyn/dcrqn zpnfd"
 I SUGTD="H" Q "qn zipeayg"
 I SUGTD="TM" Q "gelyn zcerz"
 I SUGTD="TZ" Q "iekif qn zipeayg"
 I SUGTD="HMK" Q "dlaw / qn zipeayg"
 I SUGTD="ITK" Q "i`ln ipezp oekcr"
 I SUGTD="IHB" Q "ykx zipeayg"
 I SUGTD="ITM" Q "ykx gelyn zcerz"
 I SUGTD="ITZ" Q "xfgd ykx zcerz"
 I SUGTD="IHBZ" Q "iekif ykx zipeayg"
 Q ""
 ;
PAGEBREAK ;
 W "</table>",!
 W "<p style=""page-break-before:always"">",!
 S PG=PG+1
 D KOT(PAR)
 S SHLN=0
 Q
 ;
KOTPAR ;
 W "<span dir="""_$$^%W1DIR_""" "
 W "style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold;"_$$FONTFM^W3CSS_""">"
 W PAR_" "_$$H2U^%L1FRM($$MLNAME^W4MLPRT(PAR))_"</span><br />",!
 Q
 ;
KOT(PAR) ;
 D KOTPAR
 W "<table dir="""_$$^%W1DIR_""" >",!
 ;
 W " <tr>"
 W "  <td >"_$$^%W1DICT("MEDATE")_"</td>",!
 W "  <td "_$$HDSTYLE_">"_DAT1_"</td>",!
 W "  <td>&nbsp;</td>",!
 W "  <td >"_$$^%W1DICT("ADDATE")_"</td>",!
 W "  <td "_$$HDSTYLE_">"_DAT2_"</td>",!
 W " </tr>",!
 W "</table>",!
 ;
 W "<br /><br/>",!
 ;
 W "<table dir="""_$$^%W1DIR_""" border=""1"" width=""80%"" cellspacing=""0"">",!
 W " <tr style=""background-color:"_$$BGCOLOR^W4CSS_";color:white"" >"
 W "  <th>"_$$^%W1DICT("DATE")_"</th>"
 W "  <th>"_$$^%W1DICT("KINDOFDOCUMENT")_"</th>"
 W "  <th>"_$$^%W1DICT("NUMBEROFDOC")_"</th>"
 W "  <th>"_$$^%W1DICT("SUPPLORCUST")_"</th>"
 W "  <th>"_$$^%W1DICT("INPUT")_"</th>"
 W "  <th>"_$$^%W1DICT("DLVBACK")_"</th>"
 W "  <th>"_$$^%W1DICT("OUTPUT")_"</th>"
 W "  <th>"_$$^%W1DICT("ITRA")_"</th>"
 W " </tr>",!
 Q
 ;
RKV(RKV,COLOR,IT) ;
 I $G(COLOR)="" S COLOR="black"
 I 'RKV,'$G(IT) S RKV=""
 I RKV!$G(IT) S RKV=$J(RKV,2,2)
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
SUGTD(SUGTD,NUMBER)
 I SUGTD'="OUT" Q SUGTD
 Q $$OUTSUG(NUMBER)
 ;
OUTSUG(NUMBER) ;
 N GLOUT S GLOUT=$$^W4GL("W4DOC")
 I $D(@GLOUT@(NUMBER,"H")) Q "H"
 I $D(@GLOUT@(NUMBER,"TM")) Q "TM"
 I $D(@GLOUT@(NUMBER,"TZ")) Q "TZ"
 I $D(@GLOUT@(NUMBER,"HMK")) Q "HMK"
 Q ""
 ;
OUTNMD(OUTSUG)
 I OUTSUG="ORD" Q "(migelyn/dcrqn) dpnfd"
 I OUTSUG="H" Q "qn zipeayg"
 I OUTSUG="TM" Q "gelyn zcerz"
 I OUTSUG="TZ" Q "iekif qn zipeayg"
 I OUTSUG="HMK" Q "dlaw / qn zipeayg"
 Q ""
 ;
NOMD(NUMBER,IO,SUGTD)
 I IO="I" Q NUMBER
 I SUGTD="ORD" Q NUMBER
 N GLOUT S GLOUT=$$^W4GL("W4DOC")
 N OUTSUG S OUTSUG=$$OUTSUG(NUMBER)
 I OUTSUG'="" Q $G(^(OUTSUG))
 Q 0
 ;
INP(SUGTD) ;
 I SUGTD="OUT" Q 0
 Q 1
 ;
TZ(SUGTD) ;
 I SUGTD="TZ" Q 1
 I SUGTD="ITZ" Q 1
 I SUGTD="IHBZ" Q 1
 Q 0
 ;
IDK(SUGTD) ;
 I SUGTD="ITK" Q 1
 Q 0
 ;
ORG(ORG,IO)
 I IO="I" Q ORG_" "_$$H2U^%L1FRM($$NAME^W4SPK(ORG))
 Q ORG_" "_$$H2U^%L1FRM($$LKH^W4L(ORG))
 
 
 
 

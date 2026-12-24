W4DPRAON ; [ 25.02.20 04:53 ] [ 26.12.15 09:50 ] [ 29.09.15 07:49 ] 
 ;--- INPUT - DAT1,DAT2
 N (JB,%ARG,%REM)
 ;
 I '$G(%ARG("MEDAT")),'$G(%ARG("ADDAT")) D ASK Q
 ;
 S LKH=$G(%ARG("LKH"))
 ;;S ADLKH=$G(%ARG("ADLKH"))
 ;;I ADLKH="" S ADLKH=9999999999
 ;
 S MEDAT=$G(%ARG("MEDAT"))
 S ADDAT=$G(%ARG("ADDAT"))
 S MEDT=$$^%L1DC(MEDAT,3)
 S ADDT=$$^%L1DC(ADDAT,3)
 ;
 D DIVBUT
 ;
 D VRM,KLF
 D FRM
 D PC
 K @VRM
 Q
 ;
ASK ;
 W "<div id=""divask"" align=""center"">"
 W "<br />",!
 W "<table dir="""_$$^%W1DIR_""" width=""100%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W " <td width=""25%"">"
    W "<table dir="""_$$^%W1DIR_""" width=""100%"">",!
     D ASKLKH
    W "</table>",!
   W "</td>"
   W " <td "_$$STYLE^%W1DIR("LTR")_">"
    D ^%W1DAT("MEDAT","","<b>&nbsp;"_$$^%W1DICT("FROMDATE")_"&nbsp;</b>")
   W "</td>"
   W " <td "_$$STYLE^%W1DIR("LTR")_">"
    D ^%W1DAT("ADDAT","","<b>&nbsp;"_$$^%W1DICT("TODATE")_"&nbsp;</b>")
   W "</td>"
   W "<td width=""2%"">&nbsp;</td>",!
   W " <td>"
    D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",",,,100")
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
ASKLKH ;
  W "<tr>"
     W "<td> "
      W $$^%W1DICT("CUSTCODE")
     W "</td>",!
     W "  <td>"
      S FIND="Find('custcd','custcd','LKH','600px','120px','300px','400px','0')"
      W "<input type=""text"" tabindex=""1"" id=""custcd""  maxlength=""14"" size=""10"" onClick=""this.select()"" onChange="""_FIND_""" >",!
      W "&nbsp;<img id=""filter"" src=""w3filter.jpg"" onClick="""_FIND_""" >",!
     W "  </td>",!
  W "</tr>",!
 Q
  ;
VRM S VRM=$$^W4MAIN("VRM")
 Q
KLF S KLF=$$^W4GL("KLF")
 Q
 ;
FRM ;
 K @VRM
 I $$^W4ISCDLK(LKH) D FRMLKH(LKH) Q
 S LKH="" F  S LKH=$O(@KLF@(LKH)) Q:LKH=""  D FRMLKH(LKH)
 Q
 ;
FRMLKH(LKH) ;
 N NOM,DT,NP,A,CHK,SUM
 S NOM="" F  S NOM=$O(@KLF@(LKH,"CB",NOM)) Q:NOM=""  D
 .N HD S HD=$G(^(NOM))
 .;;S MZ=$P(HD,"\",2)
 .;;I MZ D
 ..S DT=$$^%L1DC($P(HD,"\",4),4)
 ..I DT<MEDT!(DT>ADDT) Q
 ..S @VRM@(DT,LKH,NOM,"MZ")=MZ
 .S NP="" F  S NP=$O(@KLF@(LKH,"CB",NOM,NP)) Q:NP=""  D
 ..S A=$G(^(NP))
 ..S SUM=+$$SUM(A)
 ..S DT=$$DT(A)
 ..I DT<MEDT!(DT>ADDT) Q
 ..S CHK=+$$CHK(A)
 ..S @VRM@(DT,LKH,NOM,CHK)=SUM
 Q
 ;
SUM(A)
 Q $P(A,"\")
DT(A)
 Q $$^%L1DC($P(A,"\",7),3)
CHK(A)
 Q $P(A,"\",6)
 ;
PC ;
 W "<div align=""center"">",!
 S IL=0,PG=1,RSIZE=33,SHLN=3,SSHLN=0
 D KOT
 ;
 S SSUM=0
 S DT="" F  S DT=$O(@VRM@(DT)) Q:DT=""  D
 .W "<tr>",!
 .W " <td colspan=""5"" align=""center"" style=""color:green"" >",!
 .W "<b> "_$$^%W1DICT("DATEPRAON")_" "_$ZD(DT,"DD.MM.YY")_" </b>",!
 .W " </td>",!
 .W "</tr>",!
 .S LKH="" F  S LKH=$O(@VRM@(DT,LKH)) Q:LKH=""  D
 ..S NOM="" F  S NOM=$O(@VRM@(DT,LKH,NOM)) Q:NOM=""  D
 ...S CHK="" F  S CHK=$O(@VRM@(DT,LKH,NOM,CHK)) Q:CHK=""  D
 ....S SUM=$G(^(CHK))
 ....S SHLN=SHLN+1
 ....I SHLN>RSIZE D PAGEBREAK
 ....W "<tr style=""cursor:pointer"" onClick=""OnClickTr('"_SHLN_"','"_LKH_"','"_NOM_"')"" >"
 ....W " <td "
 ....I SHLN=$$GET^%W1PRM("PRAONCUR") W " style=""border:solid 2px brown"" "
 ....W ">&nbsp;"_LKH_"&nbsp;</td>"
 ....W " <td>&nbsp;"_$$H2U^%L1FRM($$LKH^W4L(LKH))_"&nbsp;</td>"
 ....W " <td>&nbsp;"_NOM_"&nbsp;</td>"
 ....W " <td>&nbsp;"_$S(CHK="MZ":$$^%W1DICT("CASH"),1:CHK)_"&nbsp;</td>"
 ....D RKV(SUM,"darkblue")
 ....S SSUM=SSUM+SUM
 .
 .W "</tr>",!
 ;
 W "<tr style=""background-color:yellow"">"
 W " <td>&nbsp;</td>",!
 W " <td>&nbsp;</td>",!
 W " <td>&nbsp;</td>",!
 W " <td><b>"_$$^%W1DICT("TOTAL")_"&nbsp;</b></td>",!
 D RKV(SSUM,"darkblue",1)
 W "</tr>",!
 W "</table>",!
 ;
 I 'SHLN D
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
 W "<span dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(14)_""">"_$$^%W1DICT("PRAONREPORT")_"</span><br />",!
 ;
 W "<table dir="""_$$^%W1DIR_""" width=""60%"" style=""font-size:"_$$^W3FSZ(12)_";color:black"" >"
 W " <tr>"
 ;;W "  <td>"_$$^%W1DICT("MELKH")_"</td>",!
 ;;W "  <td "_$$HDSTYLE_">"_MELKH_"</td>",!
 ;;W "  <td>"_$$^%W1DICT("ADLKH")_"</td>",!
 ;;W "  <td "_$$HDSTYLE_">"_ADLKH_"</td>",!
 W "  <td>&nbsp;</td>",!
 W "  <td>&nbsp;</td>",!
 W "  <td>&nbsp;</td>",!
 W "  <td>&nbsp;</td>",!
 W "  <td>"_$$^%W1DICT("PAGE")_" : <span "_$$HDSTYLE_">"_PG_"</span></td>",!
 W " </tr>",!
 W " <tr>"
 W "  <td>"_$$^%W1DICT("MEDATE")_"</td>",!
 W "  <td "_$$HDSTYLE_">"_MEDAT_"</td>",!
 W "  <td>"_$$^%W1DICT("ADDATE")_"</td>",!
 W "  <td "_$$HDSTYLE_">"_ADDAT_"</td>",!
 W "  <td>&nbsp;</td>",!
 W " </tr>",!
 W "</table>",!
 ;
 W "<br />",!
 ;
 W "<table dir="""_$$^%W1DIR_""" border=""1"" width=""90%"" cellspacing=""0"">",!
 W " <tr style=""background-color:"_$$BGCOLOR^W4CSS_";color:white"" >"
 W "  <th>"_$$^%W1DICT("CUSTOMNUMBER")_"</th>"
 W "  <th>"_$$^%W1DICT("CUSTOMNAME")_"</th>"
 W "  <th>"_$$^%W1DICT("RECEIPTNMB")_"</th>"
 W "  <th>"_$$^%W1DICT("NCHECK")_"</th>"
 W "  <th>"_$$^%W1DICT("SUM")_"</th>"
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
HDSTYLE(STAM) ;
 Q " style=""color:brown;font-weight:bold"""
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
 
 
 

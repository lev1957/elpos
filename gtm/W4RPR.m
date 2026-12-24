W4RPR ; [ 04.04.25 10:14 ] [ 23.08.24 07:57 ] [ 17.07.23 13:17 ] 
 N OVED S OVED=$TR($G(%ARG("OVED")),"-","")
 I $G(MEDAT)="" S MEDAT=$$GETP^%W1PRM("MEDATRPR")
 I $G(ADDAT)="" S ADDAT=$G(%ARG("ADDAT"))
 ;
 I OVED?1N.N S OVED=$$DOP^W4NAME(OVED)
 W "<div align=""center"">",!
 W "<br><br><br>",!
 N WD S WD=55
 I $$GROUP S WD=45
 I $$1024^W4WDSCR S WD=WD+30
 I $$^W4TABLET=2 S WD=100
 ;
 W "<table border=""0"" style=""padding:10px;border:ridge 2px"" dir="""_$$^%W1DIR_""" width="""_WD_"%"" >",!
  D LINE
  I $$GROUP G DAT
  W "<tr>"
    W "<td colspan=""2"">",!
    W " <table width=""100%"" dir="""_$$^%W1DIR_""" border=""0""><tr>",!
    W "  <td>" W $$^%W1DICT("WORKERNUMBER")_"</td>",!
    W "  <td><input type=""text"" id=""oved""  maxlength=""5"" size=""5"" value="""_OVED_""" onClick=""this.select()"" onKeyUp=""ChangeCd()"" onChange=""Find('oved','oved','NAME')"" >",!
      W "&nbsp;<img id=""filter"" src=""w3filter.jpg"" onClick=""Find('oved','oved!','NAME')"" >",!
    W "  </td>",!
    ;
    W "  <td>"_$$^%W1DICT("NAME")_"</td>",!
    ;
    W "  <td "_$$^%W1ALIGN_" >"
     W "<input type=""text"" id=""ovednm"" readonly=""readonly"" size=""30"" value="""_$$H2U^%L1FRM($$^W4NAME(OVED))_""">",!
    W "  </td>",!
    ;
    W "</tr></table></td>",!
  W "</tr>",!
  ;
DAT ;
  W "<tr>",!
  W "<td colspan=""2"">"
  W " <table border=""0"" dir="""_$$^%W1DIR_""" width="""_$$WDDAT_""">",!
   W "<tr>"
    I '$$GROUP D 
    .  I $$^W4TABLET'=2 S %W1DAT("TD")=""
    .  W "<td >"
    .   I $$^W4TABLET=2 W "<table><tr><td>" 
    .    D ^%W1DAT("MEDAT",$G(MEDAT),$$^%W1DICT("FROMDATE")_"&nbsp;&nbsp;") W "</td>"
    .   I $$^W4TABLET=2 W "</td></tr></table>" 
    .  I $$^W4TABLET'=2 S %W1DAT("TD")=""
    .  W "<td>"
    .   I $$^W4TABLET=2 W "<table><tr><td>" 
    .    D ^%W1DAT("ADDAT",$G(ADDAT),$$^%W1DICT("UNTILDATE")_"&nbsp;&nbsp;") W "</td>"
    .   I $$^W4TABLET=2 W "</td></tr></table>" 
    ;
    I $$GROUP D
    . W "    <td width=""20%"" >"_$$^%W1DICT("CSRDATE")_" : </td>",!
    . W "    <td id=""todate"" dir=""LTR"" "_$$^%W1ALIGN_" width=""30%"" >"
    .  D ^%W1DAT("DAT","")
    . W "</td>"
    . W "<td>&nbsp;</td>"
    W "</tr>",!
   W "</table>",!
  W " </td>",!
  W "</tr>",!
 ;
 W "<tr><td colspan=""2"">&nbsp;</td></tr>",!
 ;
 W "<tr>"
  W "<td align=""center"" >"
   W $$^%W1DICT("DONAME")_$$NBSP^%L1FRM(5)
   W "<input id=""DONAME"" type=""text"" size=""15"">"
  W "</td>"
 W "</tr>",!
 ;
 W "<tr><td colspan=""2"">&nbsp;</td></tr>",!
 ;
 W "<tr>",!
 W " <td width=""50%"" align=""center"">",!
 S WTR="WORKTIMEREPAIR"
 I $$GROUP S WTR="GROUPWORKTIMEREPAIR"
 D ROUNDBUT^%W1JS("repair",$$^%W1DICT(WTR),"Repair()","color:green","wh,22")
 W "  </td>",!
 I '$$GROUP,$G(OVED) D
 .W "<td>"
 . D ROUNDBUT^%W1JS("showmonth",$$^%W1DICT("SHOWWORKERMONTHTIME"),"ShowMonth()","color:blue","wh,22")
 .W "</td>"
 ;
 W " <td align=""center"">",!
 D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
 W " </td>",!
 W "</tr>",!
 ;
 D LINE
 W "</table>",!
 W "</div>",!
 ;; I '$G(OVED) Q
 ;
 W "<br /><br />",!
 W "<div>",!
 W "</div>",!
 Q
 ;
TD W "<td width=""30%"">"
 Q
 ;
LINE ;
 W "<tr><td></td><td></td></tr>",!
 Q
 ;
TEST(OVED) ;
 N OK S OK=1
 I OVED?1N.N D  Q OK
 .S OVED=$TR($J(OVED,5)," ",0)
 .I '$D(@$$^W4GL("NAME")@(OVED)) S OK="0;NOTEXIST" Q
 .I '$$GET1^W4LEVPR(OVED,"PAIL") S OK="0;WORKERNUMBERNOTINUSE" Q
 ;
 Q "FIND"
 ;
 ;
GROUP(STAM) ;
 Q $G(%ARG("GROUP"))
 ;
WDDAT() ; 
 I $$^W4TABLET=2 Q "85%" 
 I $$1024^W4WDSCR Q "74%" 
 Q "79%"
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

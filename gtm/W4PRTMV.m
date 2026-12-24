W4PRTMV ; [ 08.02.14 14:06 ] [ 07.02.14 23:05 ] [ 27.01.14 23:04 ]
 N (JB,%ARG,%REM)
 I '$D(JB) W " JB number is not defined ! " Q
 D ^%W1ARG ; ==> PRT
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 W "<table width=""97%"" border=""1"" "
 W " dir="""_$$^%W1DIR_""" "
 W " style=""font-size:"_$$^W3FSZ(10)_""" "
 W " cellpadding=""0"" cellspacing=""0"" >",!
 ;
 W " <tr style=""font-weight:bold;text-align:center"">"
 W "  <th width=""10%"">"_$$^%W1DICT("DATE")_"</th>"
 W "  <th width=""10%"">"_$$^%W1DICT("ORGCODE")_"</th>"
 W "  <th width=""25%"">"_$$^%W1DICT("ORGNAME")_"</th>"
 W "  <th width=""15%"">"_$$^%W1DICT("DOCNAME")_"</th>"
 W "  <th width=""10%"">"_$$^%W1DICT("DOCNUMBER")_"</th>"
 W "  <th width=""10%"">"_$$^%W1DICT("QNIN")_"</th>"
 W "  <th width=""10%"">"_$$^%W1DICT("QNOUT")_"</th>"
 W "  <th width=""10%"">"_$$^%W1DICT("ITRA")_"</th>"
 W " </tr>",!
 ;
 S GLMH=$$GLSPKMH^W4SPKMH
 S GLMHP=$$GLSPKMHP^W4SPKMH
 ;
 I $L($G(PRT)) D
 .S DT="" F  S DT=$O(@GLMHP@(PRT,DT)) Q:DT=""  D
 ..S SPK="" F  S SPK=$O(@GLMHP@(PRT,DT,SPK)) Q:SPK=""  D
 ...I '$D(@GLMH@(SPK,PRT,DT)) Q
 ...S A=$G(^(DT))
 ...D STR(DT,SPK,A)
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
STR(DT,SPK,CONT)
 W "<tr style=""cursor:pointer"" "
  W " onClick=""ShowPriceList('"_SPK_"','"_$ZD(DT,"DD.MM.YY")_"','"_PRT_"')"" "
 W ">",!
 ;
 W "<td>&nbsp;"_$ZD(DT,"DD.MM.YY")_"&nbsp;</td>"
 ;
 W "<td>&nbsp;"_SPK_"&nbsp;</td>"
 W "<td>&nbsp;"_$$H2U^%L1FRM($$NAME^W4SPK(SPK))_"&nbsp;</td>"
 ;
 N ITSP S ITSP=$P(CONT,"\",2),BGR="white"
 ;
 W "<td >"
  W $S(ITSP:ITSP,1:"&nbsp;")
 W "</td>",!
 ;
 N MHSP S MHSP=$P(CONT,"\")
 I MHSP="" S MHSP=$$^%W1DICT("NOTDEFINED"),BGR="yellow"
 I MHSP S MHSP=$J(MHSP,2,2),BGR="white"
 ;
 W "<td>"
  W MHSP
 W "</td>",!
 ;
 W "</tr>",!
 Q

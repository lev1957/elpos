W4MHSPKU(PRT) ; [ 01.06.23 16:08 ] [ 21.09.14 13:59 ] [ 17.09.14 19:45 ] 
 N (JB,%ARG,%REM,PRT)
 I '$D(JB) W " JB number is not defined ! " Q
 D ^%W1ARG
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 W "<table width=""98%"" border=""1"" style=""background-color:white"" "
 W " dir="""_$$^%W1DIR_""" "
 W " style=""font-size:"_$$^W3FSZ(10)_""" "
 W " cellpadding=""0"" cellspacing=""0"" >",!
 ;
 W " <tr style=""font-weight:bold;text-align:center"">"
 W "  <th>"_$$^%W1DICT("SUPPLCODE")_"</th>"
 W "  <th>"_$$^%W1DICT("SUPPLNAME")_"</th>"
 W "  <th>"_$$^%W1DICT("SUPPLITEMCODE")_"</th>"
 W "  <th>"_$$^%W1DICT("SUPPLIERPRICE")_"</th>"
 W "  <th>"_$$^%W1DICT("DISCPERCENT")_"</th>"
 W "  <th>"_$$^%W1DICT("PRICEAFTERDISCOUNT")_"</th>"
 W "  <th>"_$$^%W1DICT("LASTUPDATE")_"</th>"
 W "  <th>"_$$^%W1DICT("NEWPRICE")_"</th>"
 W "  <th>"_$$^%W1DICT("DISCPERCENT")_"</th>"
 W "  <th>"_$$^%W1DICT("PRICEAFTERDISCOUNT")_"</th>"
 W " </tr>",!
 ;
 S GLMH=$$GLSPKMH^W4SPKMH
 S GLMHP=$$GLSPKMHP^W4SPKMH
 S GLSPKMHSI=$$GLSPKMHSI^W4SPKMH
 ;
 N VRM S VRM=$$^W4MAIN("VRM")
 K @VRM
 S END=0,K=0
 ;
 S SPK="" F  S SPK=$O(@GLSPKMHSI@(PRT,SPK)) Q:SPK=""  D  Q:END
 .S DT=$O(@GLSPKMHSI@(PRT,SPK,""),-1) Q:DT=""
 .I '$D(@GLMH@(SPK,PRT,DT)) Q
 .S A=$G(^(DT))
 .S K=K+1
 .D STR(DT,SPK,A)
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
STR(DT,SPK,CONT)
 W "<tr>"
 ;
 W "<td>"_$$NBSP_SPK_"&nbsp;</td>"
 W "<td>"_$$NBSP_$$H2U^%L1FRM($$NAME^W4SPK(SPK))_"&nbsp;</td>"
 ;
 N ITSP S ITSP=$P(CONT,"\",2),BGR="white"
 ;
 W "<td >"
  W $$NBSP_$S(ITSP:ITSP,1:"&nbsp;")
 W "</td>",!
 ;
 N MHSP S MHSP=$P(CONT,"\")
 I MHSP="" S MHSP=$$^%W1DICT("NOTDEFINED"),BGR="yellow"
 I MHSP S MHSP=$J(MHSP,2,2),BGR="white"
 ;
 W "<td style=""font-weight:bold"" >"
  W $$NBSP_$J(MHSP,2,2)
 W "</td>",!
 ;
 N DISC S DISC=$P(CONT,"\",3)
 S DISC=$J(DISC,2,2),BGR="white"
 ;
 W "<td style=""font-weight:bold"" >"
  W $$NBSP_$J(DISC,2,2)
 W "</td>",!
 ;
 W "<td style=""font-weight:bold"" >"
  W $$NBSP_$J(MHSP*(100-DISC)*.01,2,2)
 W "</td>",!
 ;
 W "<td align=""center"">"_$ZD(DT,"DD.MM.YY")_"&nbsp;</td>"
 ;
 W "<td align=""center"" >"
  W "<input type=""text"" id=""mhsp"_SPK_""" size=""5"" "
   W " onKeyUp=""ChangeSupplPrice('"_SPK_"','"_PRT_"')"" "
  W " />"
 W "</td>",!
 ;
 W "<td align=""center"" >"
  W "<input type=""text"" id=""disc"_SPK_""" size=""5"" "
   W " onKeyUp=""ChangeSupplDiscount('"_SPK_"','"_PRT_"')"" "
  W " />"
 W "</td>",!
 ;
 W "<td align=""center"" id=""mhspa"_SPK_""" >"
  W "&nbsp;"
 W "</td>",!
 ;
 W "</tr>",!
 Q
 ;
 ;
FULL(STAM) ;
 Q $G(%ARG("FULL"))
 ;
SETSPPRC(PRM)
 N SPK,PRC
 S PRT=$P(PRM,";",2),SPK=$P(PRM,";",1) Q:SPK=""!(PRT="")
 S PRC=$P(PRM,";",3)
 S $P(@$$^W4MAIN("TMPPRT")@(PRT,SPK),"\")=PRC
 Q
 ;
SETSPDISC(PRM)
 N SPK,PRC
 S PRT=$P(PRM,";",2),SPK=$P(PRM,";",1) Q:SPK=""!(PRT="")
 S DISC=$P(PRM,";",3)
 S $P(@$$^W4MAIN("TMPPRT")@(PRT,SPK),"\",3)=DISC
 Q
 ;
NBSP() ;
 Q $$NBSP^%L1FRM(3)
 

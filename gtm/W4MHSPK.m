W4MHSPK ; [ 01.06.23 16:03 ] [ 18.10.14 14:19 ] [ 17.09.14 19:54 ] 
 N (JB,%ARG,%REM)
 I '$D(JB) W " JB number is not defined ! " Q
 D ^%W1ARG ; ==> PRT
 I $G(UPDATE),$L($G(PRT)) D ^W4MHSPKU(PRT) Q
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 I $$FULL D ^W4MLKOT("PRICELISTSHISTORY",$G(PRT))
 ;
 W "<table width=""98%"" border=""1"" style=""background-color:white"" "
 W " dir="""_$$^%W1DIR_""" "
 W " cellpadding=""0"" cellspacing=""0"" >",!
 ;
 W " <tr style=""font-weight:bold;text-align:center"">"
 W "  <th>"_$$^%W1DICT("DATE")_"</th>"
 W "  <th>"_$$^%W1DICT("SUPPLCODE")_"</th>"
 W "  <th>"_$$^%W1DICT("SUPPLNAME")_"</th>"
 W "  <th>"_$$^%W1DICT("SUPPLITEMCODE")_"</th>"
 W "  <th>"_$$^%W1DICT("SUPPLIERPRICE")_"</th>"
 W "  <th>"_$$^%W1DICT("DISCPERCENT")_"</th>"
 W "  <th>"_$$^%W1DICT("PRICEAFTERDISCOUNT")_"</th>"
 W " </tr>",!
 ;
 S GLMH=$$GLSPKMH^W4SPKMH
 S GLMHP=$$GLSPKMHP^W4SPKMH
 ;
 S MAX=99999999
 I '$$FULL S MAX=5
 ;
 I $L($G(PRT)) D
 .S END=0,K=0
 .S DT="" F  S DT=$O(@GLMHP@(PRT,DT),-1) Q:DT=""  D
 ..S SPK="" F  S SPK=$O(@GLMHP@(PRT,DT,SPK)) Q:SPK=""  D  Q:END
 ...;
 ...I '$D(@GLMH@(SPK,PRT,DT)) Q
 ...S A=$G(^(DT))
 ...S K=K+1 I K>MAX S END=1 Q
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
 W "<td align=""center"">"_$ZD(DT,"DD.MM.YY")_"&nbsp;</td>"
 ;
 W "<td "_$$PADDING_">&nbsp;"_SPK_"&nbsp;</td>"
 W "<td "_$$PADDING_">&nbsp;"_$$H2U^%L1FRM($$NAME^W4SPK(SPK))_"&nbsp;</td>"
 ;
 N ITSP S ITSP=$P(CONT,"\",2),BGR="white"
 ;
 W "<td "_$$PADDING_">"
  W $S(ITSP:ITSP,1:"&nbsp;")
 W "</td>",!
 ;
 N MHSP S MHSP=$P(CONT,"\")
 I MHSP S MHSP=$J(MHSP,2,2)
 ;
 W "<td "_$$PADDING_">"
  W MHSP
 W "</td>",!
 ;
 N DISC S DISC=$P(CONT,"\",3)
 S DISC=$J(DISC,2,2)
 ;
 W "<td "_$$PADDING_">"
  W DISC
 W "</td>",!
 ;
 W "<td "_$$PADDING_" >"
  W $J(MHSP*(100-DISC)*.01,2,2)
 W "</td>",!
 ;
 W "</tr>",!
 Q
 ;
 ;
FULL(STAM) ;
 Q $G(%ARG("FULL"))
 ;
NBSP() ;
 Q $$NBSP^%L1FRM(3)
 ;
PADDING()
 N PD,SM S SM=5 
 S PD=$S($$^%W1DIR="RTL":"padding-right:"_SM,1:"padding-left:"_SM)
 Q " style="""_PD_""" "
 

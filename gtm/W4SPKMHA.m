W4SPKMHA ; [ 22.02.14 12:20 ] [ 27.01.14 23:09 ] [ 14.01.14 15:27 ]
 N (JB,%ARG,%REM)
 I '$D(JB) W " JB number is not defined ! " Q
 D ^%W1ARG
 ;
 I $G(SPK)="" D  Q
 .W "<script>",!
 .W " MsgA(""SUPPLIERNOTDEFINED"")",!
 .W "</script>",!
 ;
 I $G(DAT)="" S DAT=$$LASTDAT^W4SPKMH(SPK)
 I '$G(DAT) D  Q
 .W "<script>",!
 .W " MsgA(""NODATA!"")",!
 .W "</script>",!
 ;
 S DT=$$^%L1DC(DAT,3)
 ;
 S RSIZE=40,PG=0,I=0
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 I $$SNDMAIL G BODY
 ;
 W "<div id=""divbut"" "_$$INV^%W1ALIGN_" >"
 W "<br />" D VOSC
 W "<table dir="""_$$^%W1DIR_""" width=""90%"" border=""0"" cellspacing=""0"">" D VOSC
  W "<tr>"
   W "<td width=""60%"">"
    I '$G(%ARG("PRT")) D
    .W $$^%W1DICT("PRICESLISTDATE"),"&nbsp;"
    .D SELDAT
   W "</td>",!
   W " <td>"
    D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:green",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
    D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W " </td>"
  W "</tr>" D VOSC
 W "</table>",!
 W "</div>" D VOSC
 W "<br />" D VOSC
 ;
BODY ;
 D KOTSPK^W4SPKMH(SPK,DAT,"VW") ; -- HEADER + OPEN TABLE
 ;
 N GLMH,GLMHI
 S GLMH=$$GLSPKMH^W4SPKMH_"(SPK)"
 S GLMHI=$$GLSPKMHI^W4SPKMH_"(SPK,DT)"
 ;
 S PRT="" F  S PRT=$O(@GLMHI@(PRT)) Q:PRT=""  D
 .I '$D(@GLMH@(PRT,DT)) Q
 .S A=$G(^(DT))
 .I $D(@GLMH@(PRT,DT,"DEL")) Q
 .S I=I+1 I I>RSIZE D PEREH
 .D STR^W4SPKMH(PRT,A,"VW")
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
PEREH ;
 D CLOSETBL
 D PGBREAK
 D KOTSPK^W4SPKMH(SPK,DAT,"VW")
 Q
 ;
CLOSETBL ;
 W "</table>",!
 Q
 ;
KOT(PRH) ;
 W "<br>" S PG=PG+1,I=1
 W "<table width=""94%"" dir="""_$$^%W1DIR_""">" D VOSC
  W "<tr>" D VOSC
   W "<td "
    W " style=""text-align:center;width:90%;color:darkred;font-size:"_$$^W3FSZ(18)
    W """>"
     I $G(PRH) D
      .W "&nbsp;&nbsp;"
      .W "<span style=""color:black;font-size:"_$$^W3FSZ(12)_""">"
      . W " ( "_$$^%W1DICT("CONTINUE")_" ) "
      .W "</span>" D VOSC
    W "</td>" D VOSC
    W "<td>"
     W $$^%W1DICT("PAGE")_" "_PG
    W "</td>"
  W "</tr>" D VOSC
 W "</table>",!
 ;
 D KOTSPK^W4SPKMH(SPK,DAT,"VW")
 S BORD=0 ;1
 I $$SNDMAIL S BORD=0
 ;
 Q
 ;
 ;
PGBREAK ;
 W "<p style=""page-break-before:always"">" D VOSC
 Q
 ;
VOSC ;
 I '$$SNDMAIL W !
 Q
 ;
SNDMAIL(STAM) ;
 I $G(%ARG("SNDMAIL")) Q 1
 Q 0
 ;
SELDAT ;
 N DT,GLSPKMHI S GLSPKMHI=$$GLSPKMHI^W4SPKMH_"(SPK)"
 W "<select id=""dat"" onChange=""Show()"" >",!
  S DT=99999 F  S DT=$O(@GLSPKMHI@(DT),-1) Q:DT=""  D
  .W "<option "
  . I $ZD(DT,"DD.MM.YY")=$G(%ARG("DAT")) W " selected=""selected"" "
  .W ">"_$ZD(DT,"DD.MM.YY")_"</option>",!
 W "</select>",!
 Q

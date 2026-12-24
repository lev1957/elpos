W4LKMHSL ; [ 30.09.13 10:08 ] [ 29.09.13 19:16 ] [
 N (JB,%ARG,%REM)
 S H=$G(%ARG("DT")) Q:'H
 S NP=$G(%ARG("NP")) Q:'NP
 ;
 D GL^W4LKMHST
 S KOT=$G(@GL@(H,NP))
 S DATE=$ZD(H,"DD.MM.YY")
 S HD=$P(KOT,"\")
 S CONT=$P(KOT,"\",2)
 S TIME=$P(KOT,"\",3)
 ;
 S SPAN="<span style=""font-weight:bold;"_$$FONTFM^W3CSS_""" >"
 W "<br>"_SPAN_$$^%W1DICT("MAILSENDINGDETAILS")_"</span>"
 ;
 W "<table width=""90%"" id=""TblSnd"" dir="""_$$^%W1DIR_""" >",!
  W "<tr>"
   W "<td>"_SPAN_$$^%W1DICT("DATE")_" : </span>"_DATE_"</td>"
   W "<td>"_SPAN_$$^%W1DICT("TIME")_" : </span>"_TIME_"</td>"
   W "<td>"_SPAN_$$^%W1DICT("HEADER")_" : </span>"_HD_"</td>"
   W "<td>"_SPAN_$$^%W1DICT("CONTENT")_" : </span>"_CONT_"</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "<br>",!
 ;
 W "<table width=""90%"" id=""TblSnd"" dir="""_$$^%W1DIR_""" >",!
 W "<tr>"
  W "<th width=""15%"">"_$$^%W1DICT("CUSTOMNUMBER")_"</th>"
  W "<th width=""35%"">"_$$^%W1DICT("CUSTOMNAME")_"</th>"
  W "<th width=""45%"">"_$$^%W1DICT("EMAIL")_"</th>"
  W "<th>"_$$^%W1DICT("STATUS")_"</th>"
 W "</tr>",!
 ;
 N N,KVZ,EMAIL
 S N="" F  S N=$O(@GL@(H,NP,N)) Q:N=""  D
 .S ST=$G(^(N))
 .W "<tr>"
 .W " <td>"_N_"</td>"
 .N LKH1 S LKH1=$P(ST,"\")
 .N EMAIL S EMAIL=$P(ST,"\",2)
 .N STATUS S STATUS=$P(ST,"\",2)
 .N STATUS1 S STATUS1=$S('STATUS:"OK",1:"Error "_STATUS)
 .W " <td>"_$$H2U^%L1FRM(LKH1)_"</td>"
 .W " <td>"_EMAIL_"</td>"
 .W " <td align=""center"">"_STATUS1_"</td>"
 .W "</tr>"
 ;
 W "</table>",!
 ;
 W "<br><br>",!
 ;
 W "<table dir="""_$$^%W1DIR_""" width=""40%"">",!
 W " <tr>"
 W "  <td>"
 D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINT"),"Print()","color:blue","wh,22")
 W "  </td>"
 W "  <td>"
 D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
 W "  </td>"
 W " </tr>",!
 W "</table>",!
 ;
 W "</div>",!
 Q
 ;
 ;
SELGR(PRM) ;

W4TIMPRP ; [ 26.04.26 02:16 ] [ 29.01.26 10:59 ] [ 08.01.25 14:51 ] 
 N (JB,%ARG,%REM)
 S FS=14
 D ^%W1HD("TIMEPREPREPORT")
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",! 
 W "<p></p>",!
 W "<table>"
  W "<tr>"
   W "<td>"
    D ^%W1DAT("DAT",$$^W4DZ,$$^%W1DICT("DATE"))
   W "</td>"
   D TDSP1
   W "<td>"
    D ROUNDBUT^%W1JS("submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22,,,"_FS)
   W "</td>"
   D TDSP1
   W "<td>"
    D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINT"),"Print()","color:blue","wh,22,,,"_FS)
   W "</td>"
   D TDSP1
   W "<td>"
    D ROUNDBUT^%W1JS("back",$$^%W1DICT("BACK"),"Back()","color:red","wh,22,,,"_FS)
   W "</td>"
  W "</tr>",!
 W "</table>",!
 ;
 S DAT=$G(%ARG("DAT")) Q:'DAT
 S DT=$$^%L1DC(DAT,3)
 ;
 W "<p>&nbsp;</p>",!
 W "<table id=""tbtimprp"" cellpadding=""5"" style=""font-size:"_$$^W3FSZ(12)_""" width=""60%"" >",!
  W "<tr>"
   W "<th>"_$$^%W1DICT("ORDERNUMBER")_"</th>",!
   W "<th>"_$$^%W1DICT("MKLINEINPTIME")_"</th>",!
   W "<th>"_$$^%W1DICT("ENDPREPARINGTIME")_"</th>",!
   W "<th>"_$$^%W1DICT("MAKETIME")_"</th>",!
  W "</tr>",!
  ;
 S (D1,D2)=DT,REST=""
 D FRM^W4TMPREP
 D TMP^W4TMPREP
 ;
 S (I,STIME)=0
 S N="" F  S N=$O(@TMP@(DT,N)) Q:N=""  D
 .W "<tr>"
 .S A=$G(^(N))
 .S ORD=N
 .S TIMEIN=$P(A,"\",2)
 .S TIMEOUT=$P(A,"\",3)
 .S TIMEPREP=$P(A,"\",4)
 .W "<td "
 .W $$^W4TOUCH_"=""ShowOrd('"_ORD_"')"" style=""cursor:pointer"" "
 .W ">"_ORD_"</td>"
 .S I=I+1
 .W "<td>"_TIMEIN_"</td>"
 .W "<td>"_TIMEOUT_"</td>"
 .W "<td>"_TIMEPREP_"</td>"
 .S STIME=STIME+TIMEPREP 
 .W "</tr>",!
 ;
 W "<tr style=""background-color:yellow;font-weight:bold"">",!
  D TDSP,TDSP,TDSP
  W "<td>"_$J(STIME,2,2)_"</td>"
 W "</tr>",!
 ;
 W "<tr style=""background-color:yellow;font-weight:bold"">",!
  D TDSP,TDSP
  W "<td>"_$$^%W1DICT("ORDQN")_" "_I_"</td>"
  S AVRG=0
  I I S AVRG=STIME/I
  W "<td>"_$$^%W1DICT("HACHANA")_" "_$J(AVRG,2,2)_"</td>"
 W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ; 
TDSP ;
 W "<td>&nbsp;</td>"
 Q 
TDSP1 ;
 W "<td width=""2%"">&nbsp;</td>"
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

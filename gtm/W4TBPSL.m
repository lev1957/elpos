W4TBPSL ; [ 15.07.26 17:57 ] [ 08.04.25 13:01 ] [ 26.11.23 11:28 ] 
 N (JB,%ARG,%REM)
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 
  D ^%W1HD("COURIERTABLE","",2)
 
  W "<br><br>",!
  ;
  W "<table id=""TblPsl"" width=""60%"" border=""1"" "
    W "cellspacing=""0"" cellpadding=""0"" ",!
  W ">"
   W "<tr>"
    W "<th>"_$$^%W1DICT("COURIERNUMBER")_"</th>"
    W "<th>"_$$^%W1DICT("WORKERNUMBER")_"</th>"
    W "<th>"_$$^%W1DICT("COURIERNAME")_"</th>" 
    W "<th>"_$$^%W1DICT("PHONE")_"</th>" 
   W "</tr>",!
   ;
   S GL=$$^W4GL("P1SL")
   ;
   I $$MM^W4PRM D CRSL
   ;
   I '$$MM^W4PRM D
   .N GL,GLNAME
   .S GL=$$^W4GL("P1SL")
   .S GLNAME=$$^W4GL("NAME")
   .N N S N="" F  S N=$O(@GLNAME@(N)) Q:N=""  D
   ..N OV S OV=$$DOP^W4NAME(N)
   ..I '$$SL^W4LEVPR(OV) Q
   ..I $D(@GL@(+OV)) Q
   ..S @GL@(+OV)=$$GET1^W4LEVPR(OV,"SHEM")
   ..S $P(@GL@(+OV,1),"\")=OV
   ..S $P(@GL@(+OV,1),"\",2)=$$GET1^W4LEVPR(OV,"TEL")
   ;
   S N=0 F  S N=$O(@GL@(N)) Q:N=""  D
   .S OV=$P($G(@GL@(N,1)),"\")
   .S NM=$G(@GL@(N))
   .I $L(OV)'=5!'OV D
   ..S OV=$$OVSL(NM)
   ..S $P(@GL@(N,1),"\")=OV
   .N NOPAIL S NOPAIL=($$GET1^W4LEVPR(OV,"PAIL")=0)
   .;;I 'OV S OV=$TR($J(N,5)," ",0)
   .
   .;;I $$GET1^W4LEVPR(OV,"PAIL")=0!(OV?1"0"."0") Q
   .
   .W "<tr "
   .D 
   ..I NOPAIL!(+OV=0) D  Q
   ...W "style=""background-color:pink"" "
   ..I $$SPA^%L1FRM(NM)'=$$SPA^%L1FRM($$^W4NAME(OV)) D
   ...W "style=""background-color:yellow"" "
   .W ">"
   . W "<td align=""center"" >"
   .  W N
   . W "</td>"
   .
   . W "<td align=""center"" >"
   .  W OV
   .  I NOPAIL W " <span style=""color:red;font-size:"_$$^W3FSZ(20)_""">-</span>"
   .  W "<br><span style=""color:grey"">"_$$H2U^%L1FRM($$^W4NAME(OV))_"</span>"
   . W "</td>"
   .
   . W "<td align=""center"" >"
   .  W $$H2U^%L1FRM(NM) ;; $$H2U^%L1FRM($$^W4NAME(OV))
   . W "</td>"
   .
   . W "<td align=""center"" >"
   .  W "<input id=""tel"_N_""" type=""text"" size=""23"" "
   .   ;;W " value="""_$$GET1^W4LEVPR(OV,"TEL")_""" "
   .   W " value="""_$P($G(@GL@(N,1)),"\",2)_""" "
   .  W " />"
   . W "</td>"
   .W "</tr>"
   ;
   W "</table>",!
  W "</div>",!
 Q
 ;
 ;
SAVE(PRM) ;
 N PSL,TEL
 S PSL=$P(PRM,";") I 'PSL Q 0
 S TEL=$P(PRM,";",2)
 N OV S OV=$P($G(@$$^W4GL("P1SL")@(PSL,1)),"\")
 N NMSL S NMSL=$G(@$$^W4GL("P1SL")@(PSL))
 I 'OV S OV=$$OVSL(NMSL)
 S $P(@$$^W4GL("P1SL")@(PSL,1),"\",1)=OV
 S $P(@$$^W4GL("P1SL")@(PSL,1),"\",2)=TEL
 I OV'="" S @$$^W4GL("NAME")@(OV,4)=TEL
 I $$TEAV^W4PRM S RES=$$CRSLTV^W4LEVPR(OV,NMSL,TEL)
 Q 1
 ;
CRSL ;
 N GL,GLNAME
 S GL=$$^W4GL("P1SL")
 S GLNAME=$$^W4GL("NAME")
 K @GL
 S N="" F  S N=$O(@GLNAME@(N)) Q:N=""  D
 .S OV=$$DOP^W4NAME(N)
 .I '$$SL^W4LEVPR(OV) Q
 .S @GL@(+OV)=$$GET1^W4LEVPR(OV,"SHEM")
 .S $P(@GL@(+OV,1),"\")=OV
 .S $P(@GL@(+OV,1),"\",2)=$$GET1^W4LEVPR(OV,"TEL")
 Q
 ;
OVSL(NM) 
 N N,OV,OK,NMOV S OV="",OK=""
 S NM=$$SPA^%L1FRM(NM)
 S N="" F  S N=$O(@$$^W4GL("NAME")@(N)) Q:N=""  D  Q:OK
 .S NMOV=$G(@$$^W4GL("NAME",1)) 
 .I $$SPA^%L1FRM(NMOV)=NM S OK=N 
 ;
 Q $TR($J(OK,5)," ",0)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

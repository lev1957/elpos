W4LKHHIP ; [ 09.02.25 04:47 ] [ 08.02.25 10:50 ] [ 07.02.25 12:05 ] 
 N (JB,%ARG,%REM)
 ; 
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  W "<table dir="_$$^%W1DIR_" padding=""1px"" border=""0"" "
  W " width=""100%"" style=""font-size:"_$$^W3FSZ(12)
  W ";color:black;font-weight:bold;"_$$FONTFM^W3CSS_""" >",!
   W "<tr>"
     W "<td>"_$$^%W1DICT("CUSTOMNAME")_$$NBSP^%L1FRM(3)
      W "<input type=""text"" size=""16"" maxlength=""22"" id=""lkhname"" >"
     W "</td>"
     ;
     W "<td>"_$$^%W1DICT("TEL")_$$NBSP^%L1FRM(3)
      W "<input type=""text"" size=""10"" maxlength=""12"" id=""tel"" >"
     W "</td>"
     W "<td>"_$$^%W1DICT("TZ")_$$NBSP^%L1FRM(3)
      W "<input type=""text"" size=""10"" maxlength=""9"" id=""tz"" >"
     W "</td>"
     ;
     W "<td>"_$$^%W1DICT("ACCOUNT")_$$NBSP^%L1FRM(3)
      W "<input type=""text"" size=""10"" maxlength=""9"" id=""accnt"" >"
     W "</td>"
     ; 
     W "<td>"
      S W4SBMBCK("SZ")=12
      D ^W4SBMBCK
     W "</td>"
   W "</tr>",!
 W "</table>",!
 ; 
 I $G(%ARG("TZ"))="",$G(%ARG("TEL"))="",$G(%ARG("ACCNT"))="",$G(%ARG("LKH1"))="" Q
 ;
 S GL=$$^W4GL("LKH")
 S TMPL=$$^W4MAIN("TMPL") K @TMPL
 ;
 S N=999
 F  S N=$O(@GL@(N)) Q:N=""  D
 .S NM=$$LKH^W4L(N)
 .S LKH1=$$SPA^%L1FRM($G(%ARG("LKH1")))
 .S TZ=$$SPA^%L1FRM($G(%ARG("TZ")))
 .S TEL=$$SPA^%L1FRM($G(%ARG("TEL")))
 .S ACCNT=$$SPA^%L1FRM($G(%ARG("ACCNT")))
 .S OK=0
 .I $L(LKH1),$$SRCH^W1SRCH(NM,LKH1) S OK=1
 .I +TZ,+$$TZ^W4L(N)=+TZ S OK=1
 .I +TEL,$$TEL($$TELB^W4L(N))=$$TEL(TEL) S OK=1
 .I +TEL,$$TEL($$TELA^W4L(N))=$$TEL(TEL) S OK=1
 .I +TEL,$$TEL($$PELE^W4L(N))=$$TEL(TEL) S OK=1
 .I ACCNT'="",$$HESB^W4L(N)=ACCNT S OK=1
 .I ACCNT'="",$$DEFNHSB^W4HSVCB(N)=ACCNT S OK=1
 .Q:'OK
 .S @TMPL@(N)=$$LKH^W4L(N)
 ;
 W "<br><br>",!
  W "<div style=""overflow-y:auto;background-color:white;height:80%;width:60%;border:1px solid"" dir="""_$$^%W1DIR_""">",!
  W "<p></p>",! 
  W "<table id=""TblShow"" style=""width:90%"" cellpadding=""3px"" >",!
  S N="" F  S N=$O(@TMPL@(N)) Q:N=""  D
  .  S A=$G(^(N))
  .  W "<tr "_$$^W4TOUCH_"=""ClickLkh('"_N_"')"" "
  .   W " style=""color:blue;cursor:pointer;font-size:"_$$^W3FSZ(12)_""" "
  .  W ">",!
  .   W "<td width=""15%"">"_N_"</td>"
  .   W "<td>"
  .    W $$H2U^%L1FRM(A)
  .   W "</td>"
  .  W "</tr>",!
  W "</table>",!
 W "</div>",! 
 W "</div>",!
 Q
 ;
TEL(TEL) ; 
 Q +$TR(TEL,"-","")
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

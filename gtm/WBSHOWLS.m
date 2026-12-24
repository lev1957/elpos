WBSHOWLS ; [ 28.07.15 18:01 ] [ 15.07.15 08:14 ] [ 23.06.15 06:11 ]
 N (JB,%ARG,%REM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br>"
 D CLOSE
 W "<br><br>",!
 ;
 W "<span style=""font-size:"_$$^W3FSZ(12)_";"_$$FONTFM^W3CSS_""">"
  W $$VWCLUB^WBCARD
 W "</span>",!
 W "<br>",!
 ;
 W "<table border=""1"" style=""font-size:"_$$^W3FSZ(12)_";width:80%"" "
 W " cellpadding=""8"" cellspacing=""0"">",!
 ;
 S VRM=$$^WBVRM
 ;
 W "<tr style=""height:35px;font-size:"_$$^W3FSZ(12)_""">"
  W "<th>"_$$^%W1DICT("CARDNUMBER")_"</th>"
  W "<th>"_$$^%W1DICT("CUSTOMNAME")_"</th>"
  W "<th>"_$$^%W1DICT("PAIL")_"</th>"
  W "<th>"_$$^%W1DICT("UNTILMMYY")_"</th>"
 W "</tr>",!
 ;
 S N="" F  S N=$O(@VRM@(N)) Q:N=""  D
 .S A=$G(^(N))
 .W "<tr style=""cursor:pointer"" "_$$^W4TOUCH_"=""Click('"_N_"')"">"
 . I $$^WBPARAM("ACT"),$$CARD^WBVRM(N)'=-1 Q
 . I $$^WBPARAM("DEACT"),$$CARD^WBVRM(N)=-1 Q
 . W "<td>"_$$CARD^WBVRM(N)_"</td>"
 . W "<td>"_$$H2U^%L1FRM($$NAME^WBVRM(N))_"</td>"
 . S ACT=$$PAIL^WBVRM(N)
 . S ACT=$S(ACT:"lirt",1:"lirt `l")
 . S ACT=$$H2U^%L1FRM(ACT)
 . W "<td>"_ACT_"</td>"
 . W "<td>"_$$TOKEF^WBVRM(N)_"</td>"
 .W "</tr>",!
 W "</table>",!
 ;
 W "<br><br>",!
 D CLOSE
 W "</div>",!
 Q
 ;
 ;
CLICK(INDEX) ;
 N A S A=$G(@$$^WBVRM@(INDEX)) I A="" Q "NOTCUST"
 N CARD S CARD=$$CARD^WBVRM(INDEX)
 N CUSTID S CUSTID=$$CUSTID^WBVRM(INDEX)
 ;
 I '$$^WBPARAM("DEACT"),CARD=-1,CUSTID Q "BELONG"
 ;
 D SETCARD^WBCARD(CARD)
 I '$$^WBPARAM("ACT") Q "QCKID"
 ;
 Q "ACT"
 ;
 ;
CLOSE ;
 N PROC
 S PROC="WbClose()"
 I $$^WBPARAM("ORD") S PROC="BackHref('HRFHZ',parent)"
 D ^W4BTN("CLOSE",PROC,"red")
 Q

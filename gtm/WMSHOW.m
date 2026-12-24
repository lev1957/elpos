WMSHOW ; [ 26.10.15 10:02 ] [ 25.10.15 19:14 ] [ 19.10.15 20:06 ]
 N (JB,%ARG,%REM)
 S GL=$$^WMTMP
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
  I '$G(%ARG("NOBR")) W "<br>"
  ;
  I $L($G(%ARG("HD"))) D
  .D ^%L1WEBHD(%ARG("HD"))
  ;
  W "<br>"
  S PAD=8
  I $G(%ARG("PAD")) S PAD=%ARG("PAD")
  ;
  W "<table width=""90%"">",!
   W "<tr><td width=""18%"">",!
    D BTN
   W "</td>"
  ;
   W "<td>",!
    W "<table width=""82%"" cellpadding="""_PAD_"px"" style=""font-size:"_$$^W3FSZ(12)
    W ";border:groove 2px grey;background-color:white"" "
    W ">",!
    S N="" F  S N=$O(@GL@(N)) Q:N=""  I N D
    .S A=$G(^(N))
    .S COLOR=$P(A,":",$L(A,":"))
    .S NM=$P(A,":",$L(A,":")-1)
    .S VL=$P(A,":",1,$L(A,":")-2)
    .W "<tr>"
    . W "<td width=""40%"" style="""
    . I $D(@GL@(N,"B")) W "font-weight:bold"
    . W """>"
    .  W $$H2U^%L1FRM(NM)
    . W "</td>",!
    . I COLOR="" S COLOR="blue"
    . W "<td style=""color:"_COLOR_""" >"
    .  W $$H2U^%L1FRM(VL)
    . W "</td>",!
    .W "</tr>",!
    W "</table>",!
   W "</td>"
  W "</tr>",!
  W "</table>",!
  ;
END ;
 W "</div>",!
 Q
 ;
 ;
BTN ;
  W "<table width=""100%"">",!
   W "<tr>"
    W "<td>"
    ;
    I $$^WMPARAM("ORD")="PAY",$G(%ARG("PAID")) G BACK
    ;
    I $$^WMPARAM("BALANCE")!$G(%ARG("BALANCE")) D
    .D ^W4BTN("PRINTITRA","PrintStatus('BALANCE')","blue")
    ;
    .I $G(%ARG("NOBACK")) D  Q
    ..D ^W4BTN("CLOSE",SBMPROC,"green",1)
    .
    .N NM S NM="SUBMIT"
    .D ^W4BTN(NM,SBMPROC,"green")
    ;
    I $$^WMPARAM("LOADC")!$$^WMPARAM("DELLOAD")!($$^WMPARAM("ORD")="PAY") D
    .S SBMPROC=$G(%ARG("PROC"))
    .I SBMPROC="" S SBMPROC="Back()"
    .
    .I $G(%ARG("NOBACK")) D  Q
    ..D ^W4BTN("CLOSE",SBMPROC,"green",1)
    .
    .I $$^WMPARAM("ORD")'="PAY" D
    ..N NM
    ..S NM="LOADBUDGET2CARD"
    ..I $$^WMPARAM("DELLOAD") S NM="DELETELOADING"
    ..D ^W4BTN(NM,SBMPROC,"green")
    .
    .I $$^WMPARAM("ORD")="PAY"!'$G(%ARG("PAID")) D
    ..N NM
    ..I '$$CASHBACK^WMPRM S NM="PAY"
    ..I $$CASHBACK^WMPRM S NM="USEBONUS"
    ..D ^W4BTN(NM,"Bonus('1')","green")
    ..I $$CASHBACK^WMPRM D
    ...W "</td></tr>",!
    ...W "<tr><td>&nbsp;</td></tr>",!
    ...W "<tr><td>",!
    ...S NM="ACCUMULATEBONUS"
    ...D ^W4BTN(NM,"Bonus('0')","blue")
   ;
   W "</td>" ;; -- END SUBMIT
   W "</tr>",!
    ;
BACK ;
    I '$G(%ARG("NOBACK")) D
    .W "<tr><td>&nbsp;</td></tr>",!
    .W "<tr><td>"
    . D ^W4BTN("BACK","Back()","red")
    .W "</td></tr>"
  W "</table>",!
  Q

WBSHOW(GL) ; [ 28.07.15 04:40 ] [ 15.07.15 22:33 ] [ 12.07.15 08:50 ]
 N (JB,%ARG,%REM,GL)
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
  I '$G(%ARG("NOBR")) W "<br>"
  I $L($G(%ARG("HD"))) D
  .D ^%L1WEBHD(%ARG("HD"))
  W "<br>"
  S PAD=8
  I $G(%ARG("PAD")) S PAD=%ARG("PAD")
  ;
  W "<table width=""70%"" cellpadding="""_PAD_"px"" style=""font-size:"_$$^W3FSZ(12)
  W ";border:groove 2px grey;background-color:white"" "
  W ">",!
  S N="" F  S N=$O(@GL@(N)) Q:N=""  I N D
  .S A=$G(^(N))
  .S NM=$P(A,":",$L(A,":"))
  .S VL=$P(A,":",1,$L(A,":")-1)
  .W "<tr>"
  . W "<td width=""40%"" style="""
  . I $D(@GL@(N,"B")) W "font-weight:bold"
  . W """>"
  .  W $$H2U^%L1FRM(NM)
  . W "</td>",!
  . W "<td style=""color:blue"" >"
  .  W $$H2U^%L1FRM(VL)
  . W "</td>",!
  .W "</tr>",!
  W "</table>",!
  ;
  W "<br><br>",!
  ;
  D BTN
  ;
END ;
 W "</div>",!
 Q
 ;
 ;
BTN ;
  I $$^WBPARAM("ORD")="PAY",$G(%ARG("MSG"))="" Q
  I $$^WBPARAM("ORD")="PAY" S %ARG("NOBACK")=1,%ARG("PROC")="BackOK('BSL')"
  I $$^WBPARAM("ORD")="NKD",$G(%ARG("VZ"))="SUM" Q
  ;
  W "<table>",!
   W "<tr>"
    W "<td>"
     I $$^WBPARAM("DEACT") D
     .D ^W4BTN("CANCELCARD","Deact()","brown")
     ;
     I $$^WBPARAM("STAT")!$G(%ARG("STAT")) D
     .D ^W4BTN("PRINTSTATUS","PrintStatus('STAT')","blue")
     ;
     I $$^WBPARAM("ITRA")!$G(%ARG("ITRA")) D
     .D ^W4BTN("PRINTITRA","PrintStatus('ITRA')","blue")
     ;
     I '$$^WBPARAM("DEACT"),'$$^WBPARAM("STAT"),'$$^WBPARAM("ITRA") D
     .S SBMPROC=$G(%ARG("PROC"))
     .I SBMPROC="" S SBMPROC="Back()"
     .
     .I $G(%ARG("NOBACK")) D  Q
     ..D ^W4BTN("CLOSE",SBMPROC,"green",1)
     .
     .N NM S NM="SUBMIT"
     .I $$^WBPARAM("LOADC") S NM="LOADBUDGET2CARD"
     .I $$^WBPARAM("DELLOAD") S NM="DELETELOADING"
     .D ^W4BTN(NM,SBMPROC,"green")
     ;
    W "</td>" ;; -- END SUBMIT
    ;
    I '$G(%ARG("NOBACK")) D
    .W "<td>&nbsp;</td>"
    .W "<td>"
    . D ^W4BTN("BACK","Back()","red")
    .W "</td>"
   W "</tr>",!
  W "</table>",!
  Q

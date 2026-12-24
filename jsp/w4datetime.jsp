<html>
<!-- -------------------- w4datetime.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4IN S DTZ=$S($$GET^%W1PRM("W4LKH"):+$H,1:P1DZ)' />

<script>

<%@ include file="w1proc.jsp" %>

function Submit()
{
  var prm="w4datetime.Submit;"+GetVl("DAT:D")+";"+GetVl("SHAA:T")
  //alert("prm="+prm)
  //MsgI("WAIT")
  GetId("msg").style.display=""
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SET^W4DTMRPR(PRM) W 1' varName='PRM' varValue='prm' />
  MsgI("DONE")
  setTimeout("Back()",2000)
} 

function Back()
{
   if ( BackHref("HRFB",parent) ) return ;
   parent.location.replace("w4service.jsp?JB="+GetJB())
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:exec expr='D ^%W1HD("DATETIMEREPAIR")' />
  <br><br>

 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="<m:out expr='$S($$^W4TABLET=1:100,$$1024^W4WDSCR:60,1:40)' />%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
      <td dir="LTR"><m:exec expr='D ^%W1DAT("DAT",+$H,$$^%W1DICT("DATE"))' /> </td>
      <td dir="LTR"><m:exec expr='D HR^W4DTMRPR,MN^W4DTMRPR' /> </td>
      <td width="15%">&nbsp;</td> 
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 

  </table>
  <br><br><br>
  <p id="msg" style="font-size:<m:out expr='$$^W3FSZ(18)' />;display:none">WAIT ...</p> 
 </div>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>



















































































































































































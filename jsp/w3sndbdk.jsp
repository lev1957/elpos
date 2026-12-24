<html>
<!-- --------------------- W3SNDBDK.JSP ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W3RCV")' />
</m:if>

<script>
var a,t
function SubmitOrd(hz,jb)
{
 hz=hz+""
 ok=document.getElementById("ok")
 nok=document.getElementById("nok")
 a=<m:serverExec expr="D SND^W3RCVORD(HZ) W +$G(OKSHD)" varName="HZ" varValue="hz" /> 
 if (+a==11111) { ok.value=+ok.value+1 }
 else { nok.value=+nok.value+1 } 
 t=setTimeout("SubmitOrd("+hz+","+jb+")",1000)
}

function Close()
{
 self.close()
}
</script>
</head>

<body onLoad="SubmitOrd(17231,17231)" >
<input type="button" value="CLOSE" onClick="Close()" /><br />
OK:<input type="text" id="ok" value="0"><br />
NOK:<input type="text" id="nok" value="0"><br />
</m:session>
</body>
</html>

























































































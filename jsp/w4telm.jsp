<html>
<!-- ----------- w4telm.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO")' />
</m:if>

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D INIT^W4TELREP S %ARG("SMALL")=1' />

<script>
function OnLoad()
{
 <m:if expr='$G(%ARG("NET"))=2'>
  <m:exec expr='S %ARG("BACK")=2' />
 </m:if>

 var to="w4telmenu.jsp?JB=<m:out expr='+$G(JB)'/>&VP=TELMENU&VZ=ASK&NP=1"
 to=to+"&SMALL=1&NOBACK=<m:out expr='+$G(%ARG("BACK"))=0' />"
 to=to+"&OPNWND=<m:out expr='+$G(%ARG("OPNWND"))' />"
 to=to+"&FIRST=1&BACK=<m:out expr='$G(%ARG("BACK"))' />"
 to=to+"&NET=<m:out expr='$G(%ARG("NET"))' />"
 //alert("w4telm.OnLoad.to="+to)

 self.location.replace(to)
}
</script>

<body onLoad="OnLoad()" />
</body>
</m:session>
</html>




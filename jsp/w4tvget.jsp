<html>
<!-- -------------------- w4tvget.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4TVGET")' />
</m:if>

<script>
/*
var t 
function Wait4Cash()
{
 <m:if expr='$G(%ARG("paymenttype"))="coc"' >
  var to="w4pay.jsp?JB=<m:out expr='+$G(%ARG("JBMZSM"))' />"
  //console.log("w4tvget.Wait4Cash.to="+to)
  parent.parent.location.replace(to)
  clearTimeout(t)
  return
 </m:if>
 t=setTimeout("Wait4Cash()",500)
}

function OnLoad()
{
 <m:if expr='$$MZSM^W4PRM'>
  Wait4Cash()
 </m:if>
}
*/ 

function OnLoad()
{
}
</script>

</head>

<body onLoad="OnLoad()">

 <m:exec expr='D ^W4TVGET' />

</body>
</m:session>
</html>




















































































































































































<html>
<!-- --------------- W3RCVRM.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Order receive</title>
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W3RCVR")' />
</m:if>

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='K MSD D ^%W1ARG,^W3CSS' />

<m:if expr='$G(%ARG("MSDRM"))' >
  <m:exec expr='D COUNTRY^W3MSDRG D PUT^%W1PRM("MSDRM",%ARG("MSDRM")) D PUT^%W1PRM("LNG",%W1LNG)' />
</m:if>

<head>
<script>
<%@ include file="w1procg.jsp" %>

function OnLoad()
{
}
</script>
</head>

<body onLoad="OnLoad()" style="<m:out expr='$$BG^W4BGBODY' />" >

 <m:exec expr='D ^W3RCVRM($G(%ARG("MSDRM")))' />

</m:session>
</body>
</html>



































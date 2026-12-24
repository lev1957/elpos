<html>
<!-- -------------------- w4mdbpc.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0'>
 <m:setSessionId expr='$$^%W1SsID("W4MDBPC")' />
</m:if>
</head>

<script>
function OnLoad() 
{
}
</script>

<body onLoad="OnLoad()">

 <m:exec expr='D ^W4MDBPC($G(%ARG("ORD")))' />

</body>
</m:session>
</html>



















































































































































































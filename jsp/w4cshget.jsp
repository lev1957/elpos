<html>
<!-- -------------------- w4cshget.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CSHGET")' />
</m:if>

<script>
function OnLoad()
{
}
</script>

</head>

<body onLoad="OnLoad()">

 <m:exec expr='D ^W4CSHGET' />

</body>
</m:session>
</html>



















































































































































































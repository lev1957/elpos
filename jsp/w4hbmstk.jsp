<html>
<!-- -------------------- w4hbmstk.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4HBMSTK")' />
</m:if>

<script>
function OnLoad()
{
}

</script>

</head>


<body onLoad="OnLoad()">
 <m:exec expr='D ^W4HBMSTK' />
</body>
</m:session>
</html>



















































































































































































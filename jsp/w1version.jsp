<html>
<!-- -------------------- w1version.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W1VERSION")' />
</m:if>

<m:exec expr='D ^%W1ARG,^W3CSS' /> 

<script>

<%@ include file="w1procg.jsp" %>

function Back()
{
}

</script>
</head>

<body>

 <m:exec expr='D ^W1VERSION' />

</body>
</m:session>
</html>



















































































































































































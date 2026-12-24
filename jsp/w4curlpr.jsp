<html>
<!-- -------------------- w4curlpr.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CURLPR")' />
</m:if>

<style>
body, div, p {
  user-select: text;
}
</style>

<script>
</script>
</head>

<body>

 <m:exec expr='D ^W4CURLPR($G(%ARG("DAT")),$G(%ARG("ORD")))' />


</body>
</m:session>
</html>



















































































































































































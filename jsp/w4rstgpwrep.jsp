<html>
<!-- -------------------- w4rstgpwrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4RSTGPW")' />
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

 <m:exec expr='D ^W4RSTGPW($G(%ARG("DAT")))' />

</body>
</m:session>
</html>



















































































































































































<html>
<!-- -------------------- w4tvpr.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4TVPR")' />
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

<m:if expr='+$G(%ARG("MZSM"))=0'>
 <m:exec expr='D ^W4TVPR($G(%ARG("DAT")),$G(%ARG("ORD")))' />
</m:if>

<m:if expr='+$G(%ARG("MZSM"))=1'>
 <m:exec expr='D ^W4MZSMPR($G(%ARG("DAT")))' />
</m:if>

</body>
</m:session>
</html>



















































































































































































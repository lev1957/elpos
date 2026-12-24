<html>
<!-- -------------------- w4trcpr.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4TRCPR")' />
</m:if>

<style>
body, div, p {
  user-select: text;
}
</style>

<script>
function OnLoad()
{
 //console.log("w4trcpr.ref="+self.location.href)
}
</script>
</head>

<body onLoad="OnLoad()">

 <m:exec expr='D ^W4TRCPR($G(%ARG("DAT")))' />

</body>
</m:session>
</html>



















































































































































































<html>
<!-- -------------------- w4vwdlv.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4VWDLV")' />
</m:if>

<script> 
function OnLoad()
{
  var to="w4vwdlv1.jsp?JB=<m:out expr='$G(JB)' />"
  self.location.replace(to)
}
</script> 
</head>


<body onLoad='OnLoad()'>

</body>
</m:session>
</html>



















































































































































































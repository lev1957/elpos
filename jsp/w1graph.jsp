
<!-- -------------------- w1graph.jsp ---------------- -->
<html>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<head>
<script>
function OnLoad()  
{
}
</script>
</head>

<body style="background-color:white" onLoad="OnLoad()" >
<m:exec expr='D ^W1GRAPH' />
</body>

</m:session>

</html>

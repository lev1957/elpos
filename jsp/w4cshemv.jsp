<html>
<!-- ----------- w4cshemv.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function OnLoad()
{
} 
</script>

</head>
<body onLoad='OnLoad()' >
 
<m:exec expr='D ^W4CSHEMV' />

</m:session>
</body>
</html>



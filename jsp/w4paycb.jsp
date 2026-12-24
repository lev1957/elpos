<html>
<!-- ----------- w4paycb.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4PAYC" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function OnLoad()
{
 //alert("w4paycb -  Load")
} 
</script>

</head>
<body onLoad='OnLoad()' >
 
<m:exec expr='D ^W4PAYCB' />

</m:session>
</body>
</html>



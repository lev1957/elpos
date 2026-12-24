
<html>
<!-- ----------- w4yesno.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4YESNO" D ^%W1ARG,^W4CSS' />

<script>
 
<%@ include file="w1prcg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4procord.jsp" %>

function OnLoad()
{
} 

function OnUnload()
{ 
} 
</script>

</head>
<body onLoad='OnLoad()' onUnload="OnUnload()" >
<m:exec expr='D ^W4YESNO' />

</m:session>
</body>
</html>




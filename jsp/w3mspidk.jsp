<html>
<head>
<title>Create & update "delivery-items" prices list</title>
<!-- ---------------- W3MSPIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3MSPIDK" D ^%W1ARG K ^TMPLAST(JB)' />

<m:exec expr='S EEFROM="W3MSPIDK" D ^W3CSS' />
<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>

function OnLoad()
{
}
</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W3PARMSL' />
</m:session>
</body>
</html>





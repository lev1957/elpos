<html>
<head>
<title>Create & update "groups-items" table</title>
<!-- ---------------- W3PRTBHIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W3PRTBHIDK" D ^%W1ARG K ^TMPLAST(JB)' />

<m:exec expr='S EEFROM="W3PRTBHIDK" D ^W3CSS' />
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
<m:exec expr='D ^W3PRTBH' />

</m:session>
</body>
</html>





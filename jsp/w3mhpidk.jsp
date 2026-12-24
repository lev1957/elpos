<html>
<head>
<!-- ---------------- W3MHPIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3MHPIDK" D ^%W1ARG K ^TMPLAST(JB)' />

<m:exec expr='S EEFROM="W3MHPIDK" D ^W3CSS' />
<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>

function OnLoad()
{
}
</script>
</head>

<body onLoad="OnLoad()" onMouseDown="parent.Hide()" >
<m:exec expr='D ^W3MHPSHA' />
</m:session>
</body>
</html>





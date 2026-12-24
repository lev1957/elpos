<html>
<head>
<!-- ---------------- W4GREIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4GREIDK" D ^%W1ARG K ^TMPLAST(JB)' />
<m:if expr="$G(MSD)" >
  <m:exec expr='S EEFROM="W4GREIDK" D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<m:exec expr='S EEFROM="W4GREIDK" D ^W3CSS' />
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
<m:exec expr='D ^W4GREMP' />
</m:session>
</body>
</html>





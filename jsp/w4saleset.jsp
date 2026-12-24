<html>
<!-- ----------- w4saleset.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<style>
 input { font-size:<m:out expr='$$^W3FSZ(11)' /> }
 td { font-size:<m:out expr='$$^W3FSZ(11)' /> }
</style>

<script>

<%@ include file="w1procg.jsp" %>

function BodyLoad()
{
}

</script>

</head>

<body onLoad="OnLoad()" onClick="parent.ifrHide('MUST','ifrmsg')">
<m:exec expr='D ^W4SALEST' />
</m:session>
</body>
</html>



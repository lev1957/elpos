<html>
<!-- -------------------- w3showfrom.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:exec expr='D ^W3CSS' />

<script>

function Back()
{
  parent.ifrHide('MUST','ifr')
}

function OnLoad()
{
}
</script>
</head>
<body >
<m:exec expr='D ^W3SHOWFR($G(%ARG("FROM")))' />
</m:session>
</body>
</html>



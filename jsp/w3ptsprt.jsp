<html>
<head>
<title>Create & update groups table</title>
<!-- ---------------- W3PTSPRT --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" />
<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>
</script>
</head>

<body>
<m:exec expr='D ^W3PTSPRT' />
</m:session>
</body>
</html>






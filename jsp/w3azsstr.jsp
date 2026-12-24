<html>
<head>
<!-- ---------------- W3AZSSTR --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG" />
<m:exec expr="D ^W3CSS" />
<script>
<%@ include file="w1tbl.jsp" %>
</script>
</head>

<body>
<m:exec expr='D ^W3AZSSTR' />
</m:session>
</body>
</html>






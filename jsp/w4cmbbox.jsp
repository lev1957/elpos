<html>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<head>

<style>
<%@ include file="w4cmbboxcss.jsp" %>
</style>

<script>
<%@ include file="w4cmbboxjs.jsp" %>
</script>
</head>

<body onMouseDown="BodyMouseDown()" onMouseUp="BodyMouseUp()" >
 <m:exec expr='D ^W4CMBBOX' />
</m:session>
</body>
</html>

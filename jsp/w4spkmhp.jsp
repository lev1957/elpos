<html>
<head>
<title>Create & update groups table</title>
<!-- ---------------- W4SPKMHP --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4SPKMHP" D ^%W1ARG,^W3CSS' />


<%@ include file="w4spkmhsize.jsp" %>

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>
<%@ include file="w4itcard.jsp" %>

</script>
</head>

<body>
<m:exec expr='D ^W4SPKMHP' />
</m:session>
</body>
</html>





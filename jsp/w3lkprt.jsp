<html>
<head>
<title>Create & update groups table</title>
<!-- ---------------- W3LKPRT --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3LKPRT" D ^%W1ARG,^W3CSS' />

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>

</script>
</head>

<body>
<m:exec expr='D ^W3LKPRT' />

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>





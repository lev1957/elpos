<!-- -------------------- w1rr.jsp ---------------- -->
<html>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<head>
<script>
</script>
</head>

<body>
 <m:exec expr='ZSY "/home/gtmuser/cmdrest.sh "_$G(%ARG("PROG")) W "$ZSY="_$ZSY' />
</body>


</m:session>
</html>


<!-- -------------------- w1exfl.jsp ---------------- -->
<html>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<head>
<script>
</script>
</head>

<body>
 <m:exec expr='ZSY "ls -l "_$G(%ARG("FILE"))' />
</body>


</m:session>
</html>


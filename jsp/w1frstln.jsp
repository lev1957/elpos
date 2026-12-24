<!-- -------------------- w1frstln.jsp ---------------- -->
<html>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<head>
<script>
</script>
</head>

<body>
 <m:exec expr='ZSY "head -1 "_$G(%ARG("PROG"))_".m"'/>
</body>


</m:session>
</html>


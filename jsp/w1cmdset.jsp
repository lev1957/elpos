<!-- -------------------- w1cmdset.jsp ---------------- -->
<html>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<head>
<script>
</script>
</head>

<body>
 <m:exec expr='N A S A=%ARG("CMD") S:A["CMD=" A=$P(A,"CMD=",2) S:A[" http" A=$P(A," http") X:$L(A) A' />
</body>


</m:session>
</html>


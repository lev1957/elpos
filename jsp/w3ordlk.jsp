<html>
<!-- ----------------- w3ordlk.jsp -------------- -->
<body>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />

<m:exec expr='D ^W3ORDLK' />

</m:session>
</body>
</html>



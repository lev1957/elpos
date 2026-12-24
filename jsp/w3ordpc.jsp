<html>
<!-- -------------- w3ordpc.jsp ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<title>Print Order</title>

<m:exec expr="D ^W3CSS" />

</style>
</head>

<body>
<m:exec expr='D ^W3ORDVW(1)' />

</m:session>
</body>
</html>















































































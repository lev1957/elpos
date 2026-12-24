<html>
<head>
<title>Item's Sales Reports</title>
<link rel="stylesheet" type="text/css" href="w3jsp.css" />
</head>
<body>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:exec expr='D ^%L1WEBHD($$^%W1DICT("ITEMS_SALES_REPORTS"))' />
<m:exec expr='D ^W1DP' />
</m:session>
</body>
</html>


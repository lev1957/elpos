<html>
<head>
<title>Order</title>
<link rel="stylesheet" type="text/css" href="w3jsp.css" />
</head>
<body>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:if expr="'$D(JB)" >
  <m:setSessionId expr='$$^%W1SsID("W2ORD")' />
</m:if>
<m:exec expr='D ^%L1WEBHD($$^%W1DICT("Order"),$$^%W1LNG)' />
<m:if expr='$D(%ARG("NORD"))' >
  <m:exec expr='D ^W2ORDSV' />
</m:if>
<m:exec expr='D ^W2ORD' />
</m:session>
</body>
</html>






<html>
<head>
<title>POS Reports</title>
<link rel="stylesheet" type="text/css" href="w3jsp.css" />
</head>
<body>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER" >
<m:exec expr="K JB" />
<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W1TOT")' />
</m:if>
<m:exec expr='D ^%L1WEBHD($$^%W1DICT("POS_Reports","","hd1"))' />
<m:exec expr='D ^W1TOT' /> 
</m:session>
</body>
</html>

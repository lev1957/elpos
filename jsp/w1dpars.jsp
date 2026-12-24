<html>
<head>
<title>Item's Sales per Houer</title>
<link rel="stylesheet" type="text/css" href="w3jsp.css" />
</head>
<body>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' /> 

<m:if expr='$D(JB)' >
  <m:exec expr='D ^%L1WEBHD($$^%W1DICT("ITEMS_SALES_HOUR_REPORT"))' /> 
  <m:if expr="'$$^%W1PCBEG(JB)" >
    <m:exec expr='D PCPRM^%W1ARG(JB)' />
    <m:exec expr='D ^%W1PCP(JB,+$G(CURSORT))' />
    <m:exec expr='D ^%W1PC1' />
  </m:if>
  <m:if expr="$$^%W1PCBEG(JB)" >
    <m:exec expr='D ^W1DPARS' />
    <m:if expr="$$ISQUERY^%W1PC" >
      <m:exec expr='N NEWMENU S NEWMENU=1 D QUERYMN^%W1PC' />
    </m:if>  
    <m:if expr="'$$ISQUERY^%W1PC" >
      <m:exec expr='D V0^%W1PC' />
      <m:exec expr='D START^%W1PCBEG(JB)' />
    </m:if>
  </m:if>
</m:if>   
</m:session>
</body>
</html>


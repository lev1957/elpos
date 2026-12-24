<html>
<head>
<title>Item's Sales per Orders</title>
<!-- --------------- W4PRHZREP.JSP ----------- -->
</head>
<body>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4PRHZ" D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4PRHZ")' />
</m:if>
<m:exec expr='S EEFROM="W4PRHZ" D ^W3CSS' /> 
<m:if expr='$D(JB)' >
    <m:exec expr='S %REPN=$G(%ARG("REPN")) S @$$^%W1GLPRM("REPN")=%REPN' />
    %REPN=<m:out expr='$G(%REPN)' />
    <m:exec expr='D ^W4PRHZ($G(%ARG("REPN")))' /> 
    <m:exec expr='D ^%L1WEBHD("ITEMSSALEPERORDERSREPORT","","hd1")' /> 

    <m:if expr="$$ISQUERY^%W1PC" >
      <m:exec expr='D QUERYMN^%W1PC' /> <!-- QUERIES LIST -->
    </m:if>  

    <m:if expr="'$$ISQUERY^%W1PC" >
     <script> 
      self.location.replace("w1query.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=1")
     </script>
    </m:if>


</m:if>   
</m:session>
</body>
</html>



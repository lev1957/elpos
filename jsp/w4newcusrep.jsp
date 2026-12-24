<html>
<head>
<title>Business Logic sales report</title>
</head>

<body>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4NEWCUSREP" D ^%W1ARG' /> 

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4NEWCUSREP")' />
</m:if>

<m:exec expr='S EEFROM="W4NEWCUSREP" D ^W3CSS' /> 
<m:if expr='$D(JB)&$G(%ARG("SHOW"))' >
    <m:exec expr='D ^%L1WEBHD("NEWCUSREPORT","","hd1")' /> 
   
    <m:exec expr='D ^W4NEWCUS($G(%ARG("MEDAT")),$G(%ARG("ADDAT")))' />

    <m:if expr="$$ISQUERY^%W1PC" >
      <m:exec expr='D QUERYMN^%W1PC' /> <!-- QUERIES LIST -->
    </m:if>  

    <m:if expr="'$$ISQUERY^%W1PC" >
     <script> 
      self.location.replace("w1query.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=1")
     </script>
    </m:if>
</body>


</m:if>   
</m:session>
</body>
</html>



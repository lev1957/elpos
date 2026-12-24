<html>
<head>
<title>Short Watch Report</title>
</head>
<body>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4LEVDREP" D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4LEVDREP")' />
</m:if>
<m:exec expr='S EEFROM="W4LEVDREP" D ^W3CSS' /> 
<m:if expr='$D(JB)&$G(%ARG("SHOW"))' >
    <m:exec expr='D ^%L1WEBHD("SHORTWATCHREPORT","","hd1")' /> 
   
    <m:exec expr='D ^W4LEVD($G(%ARG("MEDAT")),$G(%ARG("ADDAT")))' />

    <m:if expr="$$ISQUERY^%W1PC" >
      <m:exec expr='D QUERYMN^%W1PC' /> <!-- QUERIES LIST -->
    </m:if>  

    <m:if expr="'$$ISQUERY^%W1PC" >
      <m:exec expr='D V0^%W1PC' /> <!-- FORM + PARM-S QUIERIES + SAVE TO PRM FILE -->
      <m:exec expr='D START^%W1PCBEG(JB)' /> <!-- START TIME --> 
    </m:if>

</m:if>   
</m:session>
</body>
</html>



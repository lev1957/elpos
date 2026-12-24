<html>
<head>
<title>Net Sales Report per Sources</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<!--  -------------- w4gapntm.jsp --------------- -->  

<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DGAPNTM")' />
</m:if>

<script>
<%@ include file="w1procg.jsp" %>

function Back()
{
 <%@ include file="w4prsmnback.jsp" %>
}
</script>
</head>
<body>
<m:exec expr='D ^W3CSS D INIT^%W1PC' /> 

<m:if expr='$D(JB)' >
  <m:exec expr='D ^%L1WEBHD("GAPNETREPORT","","hd1")' /> 

    <m:exec expr='D ^W4GAPNTM' />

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


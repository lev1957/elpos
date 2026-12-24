<html>
<head>
<title>Net Item Sales Report</title>

<!--  -------------- w4gapntd.jsp --------------- -->  

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4ITREP")' />
</m:if>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4nethdproc.jsp" %>

function Back()
{
 //alert("Back")
}

function OnLoad()
{
 var hrf=self.location.href
 PutHrf("REPBACK",GetStam())
 PutHrf("HRFREP",hrf)
}
</script>
</head>
<body onLoad="OnLoad()">
<m:exec expr='D ^W3CSS D INIT^%W1PC' /> 

<m:if expr='$D(JB)' >
  <m:exec expr='D ^%L1WEBHD($G(%ARG("REPNAME")),"","hd1")' /> 

    <m:exec expr='D @("^"_$G(%ARG("REPN")))' />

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






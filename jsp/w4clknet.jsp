<html>
<head>
<title>Net Clock Report</title>

<!--  -------------- w4clknet.jsp --------------- -->  

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CLKNET")' />
</m:if>

<m:exec expr='D ^%W1ARG D KILL^%W1PRM("REPDAYS")' /> 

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

 <m:if expr="+$$ISQUERY^%W1PC=0" >
  var to="w1query.jsp?JB="+GetJB()+"&FIRST=1"
  self.location.replace(to)
 </m:if>
}
</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W3CSS D INIT^%W1PC' /> 

<m:if expr='$D(JB)' >
  <m:exec expr='D ^%L1WEBHD("CLKNETREPORT")' /> 

    <m:exec expr='D ^W4CLKNET' />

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



<html>
<head>
<title>Item's Delivery Sales</title>

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>

<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4DLVP" D ^%W1ARG' /> 

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DLVP")' />
</m:if>

<script>
<%@ include file="w1prcg.jsp" %>

function OnLoad()
{
  var hrf=HrefWithoutFirst()
  PutHrf("HRFREP-S",hrf)
}
</script>
</head>

<body onLoad="OnLoad()" >

<m:exec expr='S EEFROM="W4DLVP" D ^W3CSS' /> 

<m:if expr='$D(JB)&$G(%ARG("SHOW"))' >
    <m:exec expr='D ^%W1HD($$REPNAME^W4DLVP)' /> 
   
    <m:exec expr='D ^W4DLVP($G(%ARG("MEDAT")),$G(%ARG("ADDAT")))' />

    <m:if expr="$$ISQUERY^%W1PC" >
      <m:exec expr='N NONEWMENU S NONEWMENU="" D QUERYMN^%W1PC' /> <!-- QUERIES LIST -->
    </m:if>  

    <m:if expr="'$$ISQUERY^%W1PC" >
      <m:exec expr='D V0^%W1PC' /> <!-- FORM + PARM-S QUIERIES + SAVE TO PRM FILE -->
      <m:exec expr='D START^%W1PCBEG(JB)' /> <!-- START TIME --> 
    </m:if>

</m:if>   
</m:session>
</body>
</html>



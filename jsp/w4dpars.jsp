<html>
<head>
<title>Item's Sales per Houer</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4DPARS" D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DPARS")' />
</m:if>

<script>
<%@ include file="w1procg.jsp" %>

function Back()
{
 <%@ include file="w4prsmnback.jsp" %>
}

function OnLoad()
{
  var hrf=HrefWithoutFirst(self)
  PutHrf("HRFREP-S",hrf)
}
</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D KILL^%W1PRM("REPDAYS") D ^W3CSS D INIT^%W1PC D KILL^%W1PRM("W4DPARS")' /> 

<m:if expr='$D(JB)' >
  <m:if expr='+$$NEWMENU^W4PRM=0'>
   <m:exec expr='D ^%W1HD("ITEMS_SALES_HOUR_REPORT")' />
</m:if>
    <m:exec expr='D ^W4DPARS' />

    <m:if expr="$$ISQUERY^%W1PC" >
      <m:exec expr='N NEWMENU S NEWMENU=1 D QUERYMN^%W1PC' /> <!-- QUERIES LIST -->
    </m:if>  

    <m:if expr="'$$ISQUERY^%W1PC" >
      <m:exec expr='D V0^%W1PC' /> <!-- FORM + PARM-S QUIERIES + SAVE TO PRM FILE -->
      <m:exec expr='D START^%W1PCBEG(JB)' /> <!-- START TIME --> 
    </m:if>

</m:if>   
</m:session>
</body>
</html>


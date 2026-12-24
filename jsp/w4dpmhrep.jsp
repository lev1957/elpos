<html>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<head>
<title>Item's Sales per Waiter</title>
<script>
<%@ include file="w1proc.jsp" %>

function OnLoad()
{
 <m:if expr='+$G(%ARG("SHOW"))=.5' >
 CompReport("W4DPMH")
 </m:if>
}
</script>
</head>

<body onLoad="OnLoad()" >
<m:exec expr='S EEFROM="W4DPMH" D ^%W1ARG S %REPN="W4DPMH"' /> 

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DPMH")' />
</m:if>


<m:exec expr='S EEFROM="W4DPMH" D ^W3CSS' /> 

 <m:if expr='+$G(%ARG("SHOW"))=.5' >
  <m:exec expr='D ^%W1HD("ITEMSSALEPERDEPGRREPORT")' /> 
  <m:exec expr='D PUT^%W1PRM("W4DPMH",0) J ^W4DPMH($G(%ARG("MEDAT")),$G(%ARG("ADDAT")),JB)' />
  <br><br>
  <div align="center">
   <input type="text" id="work" size="<m:out expr='$$^W4WORKSZ' />">
  </div>
 </m:if>


 <m:if expr='$G(JB)&($G(%ARG("SHOW"))=1)' >
    <m:exec expr='D ^%W1HD("ITEMSSALEPERDEPGRREPORT")' /> 
    <m:if expr="$$ISQUERY^%W1PC" >
      <m:exec expr='D PUT^%W1PRM("W4DPMHTIP",$G(%ARG("TIPS"))) N NONEWMENU S NONEWMENU="" D QUERYMN^%W1PC' /> <!-- QUERIES LIST -->
    </m:if>  

    <m:if expr="+$$ISQUERY^%W1PC=0" >
      <m:exec expr='D V0^%W1PC' /> <!-- FORM + PARM-S QUIERIES + SAVE TO PRM FILE -->
      <m:exec expr='D START^%W1PCBEG(JB)' /> <!-- START TIME --> 
    </m:if>

</m:if>   
</m:session>
</body>
</html>



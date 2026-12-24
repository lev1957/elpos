<html>
<!-- --------------- W4MAILB.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Items per waiters sale report</title>
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DPBITS")' />
</m:if>

<m:exec expr='S %REPN=$G(%ARG("REPN")) D ^W3CSS,INIT^%W1PC D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<%@ include file="w800.jsp" %>

<head>
 <script>
 <%@ include file="w1procg.jsp" %>

 function OnLoad() 
 {
  var to="w1pcrep.jsp?JB="+GetJB()+"&METRH=<m:out expr='$G(%ARG("METRH"))'/>&ADTRH=<m:out expr='$G(%ARG("ADTRH"))'/>"
  //alert("to="+to) 
  self.location.replace(to)
 }
 </script> 
</head>

<body onLoad="OnLoad()" >
    <m:exec expr='D ^W4MAILB($G(%ARG("METRH")),$G(%ARG("ADTRH")))' /> 

</body>
</m:session>
</html>



































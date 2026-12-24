<html>
<!-- --------------- W4DPHNH.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Items per waiters sale report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4DPHNH" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DPHNH")' />
</m:if>
<m:exec expr='S %REPN=$G(%ARG("REPN")) D ^W3CSS,INIT^%W1PC D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='D KILL^%W1PRM("REPDAYS") PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))' />

<%@ include file="w800.jsp" %>

<script>
 <%@ include file="w1procg.jsp" %>
</script>

<body>
    <m:exec expr='D ^%L1WEBHD("DISCOUNTREPORT","","hd1")' /> 
    <m:exec expr='S %REPN=$G(%ARG("REPN")) S @$$^%W1GLPRM("REPN")=%REPN' />
    <m:exec expr='D ^W4DPHNH' /> 

    <m:if expr="$$ISQUERY^%W1PC" >
      <m:exec expr='D QUERYMN^%W1PC' /> <!-- QUERIES LIST -->
    </m:if>  

    <m:if expr="'$$ISQUERY^%W1PC" >
     <script> 
      self.location.replace("w1query.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=1")
     </script>
    </m:if>
</body>
</m:session>
</html>



































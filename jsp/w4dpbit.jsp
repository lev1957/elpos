
<html>
<!-- --------------- W4DPBIT.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Items per waiters sale report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4DPBIT" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DPBIT")' />
</m:if>
<m:exec expr='S %REPN=$G(%ARG("REPN")) D ^W3CSS,INIT^%W1PC D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='D KILL^%W1PRM("REPDAYS") D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))' />

<%@ include file="w800.jsp" %>

<script>
<%@ include file="w1procg.jsp" %>

function Back()
{
 BackHref("REPBACK")
}

function OnLoad()
{
<%@ include file="w4prsmndo.jsp" %>
}
</script>

<body onLoad="OnLoad()">
   <m:if expr='+$$NEWMENU^W4PRM=0'>
    <m:exec expr='D ^%W1HD("ITEMSDELETINGREPORT")' />
   </m:if>
    <m:exec expr='S %REPN=$G(%ARG("REPN")) S @$$^%W1GLPRM("REPN")=%REPN' />
    <m:exec expr='D ^W4DPBIT(%REPN)' /> 

    <m:if expr="$$ISQUERY^%W1PC" >
      <m:exec expr='N NEWMENU S NEWMENU=1 D QUERYMN^%W1PC' /> <!-- QUERIES LIST -->
    </m:if>  

    <m:if expr="'$$ISQUERY^%W1PC" >
     <script> 
      DoJspLink("w1query.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=1",4)
     </script>
    </m:if>
</body>
</m:session>
</html>



































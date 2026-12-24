
<html>
<!-- --------------- W4DLVP.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Items per waiters sale report</title>
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4DLVP" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DLVP")' />
</m:if>

<m:exec expr='S EEFROM="W4DLVP",%REPN="W4DLVP" S MSD=$$GETP^%W1PRM("MSD") D ^W3CSS,INIT^%W1PC' /> 
<m:exec expr='S EEFROM="W4DLVP" D:$G(%ARG("FIRST")) PUT^%W1PRM("PRPSL",+$G(%ARG("PRPSL")))' /> 
<m:exec expr='S EEFROM="W4DLVP" D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))' />

<%@ include file="w800.jsp" %>

 <frameset rows = "12%,88%" frameborder="0">

  <frame scrolling="no" src ="w4dlvphd.jsp?JB=<m:out expr='$G(JB)' />" name="hd" id="idhd" />

  <frame src ="w4dlvprep.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>



































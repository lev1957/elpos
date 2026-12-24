<html>
<!-- --------------- W4DMC.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Cibus sales report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4DMC" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DMC")' />
</m:if>
<m:exec expr='S EEFROM="W4DMC",%REPN="W4DMC" D ^W3CSS,INIT^%W1PC K ^[$$^W3MAIN]TMPMC D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='S EEFROM="W4DMC" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='S EEFROM="W4DMC" D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))' />

<%@ include file="w800.jsp" %>

 <frameset rows = "12%,88%" frameborder="0">

  <frame scrolling="no" src ="w4dmchd.jsp?JB=<m:out expr='$G(JB)' />&COLOR=DRW" name="hd" id="idhd" />

  <frame src ="w4dmcrep.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>



































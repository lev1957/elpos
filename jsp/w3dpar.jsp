
<html>
<!-- --------------- W3DPAR.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Items per table's kinds sale report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3DPAR" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3DPAR")' />
</m:if>
<m:exec expr='S EEFROM="W3DPAR",%REPN="W3DPAR" D ^W3CSS,INIT^%W1PC D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD")) D:$G(%ARG("MSDR")) PUT^%W1PRM("MSDR",%ARG("MSDR"))' /> 
<m:exec expr='S EEFROM="W3DPAR" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='S EEFROM="W3DPAR" D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))' />

<%@ include file="w800.jsp" %>

 <frameset rows = "15%,85%" frameborder="0">

  <frame scrolling="no" src ="w3dparhd.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&COLOR=DRW" name="hd" id="idhd" />

  <frame src ="w3dparrep.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>



































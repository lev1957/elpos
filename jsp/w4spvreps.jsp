
<html>
<!-- --------------- W4SPVREP.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Items report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4SPV")' />
</m:if>
<m:exec expr='D ^W3CSS D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))' />
<m:exec expr='M @$$^W4MAIN("TMPARG")=%ARG D PUT^%W1PRM("REPBACK","w4tables.jsp?JB="_$G(JB)),PUT^%W1PRM("REPNAME",$$TBLNAME^W4SPIDK)' />

<%@ include file="w800.jsp" %>

 <frameset rows = "15%,85%" frameborder="0">

  <frame scrolling="no" src ="w4spvrephd.jsp?JB=<m:out expr='$G(JB)' />&WAIT=1" name="hd" id="idhd" />

  <frame src ="w4spvprn.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>



































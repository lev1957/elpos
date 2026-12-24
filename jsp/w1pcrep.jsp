
<html>
<!-- --------------- W1PCREP.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Report generator</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W1PCREP" D ^%W1ARG D SETDAYS^%W1PC1 D SETSUGMSL^%W1PC1' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W1PCREP")' />
</m:if>
<m:exec expr='D ^%W1PCREP' /> 

<%@ include file="w800.jsp" %>

 <frameset rows = "<m:out expr='$$^W4KF(110)' />px,82%" frameborder="0">

  <frame scrolling="no" src ="w1pcrephd.jsp?JB=<m:out expr='$G(JB)' />&SIK=<m:out expr='$G(%ARG("SIK"))' />&COLOR=DRW" name="hd" id="idhd" />

  <frame src ="w1pcreport.jsp?JB=<m:out expr='$G(JB)' />&SIK=<m:out expr='$G(%ARG("SIK"))' />&FIRST=1" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>



































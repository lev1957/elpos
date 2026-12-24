
<html>
<!-- --------------- W4MAAZ.JSP ----------- -->
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Many report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4ZREP" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4MAAZ")' />
</m:if>
<m:exec expr='S EEFROM="W4ZREP" D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='S EEFROM="W4ZREP" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='S EEFROM="W4ZREP" D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))' />

<%@ include file="w800.jsp" %>

 <%@ include file="w4framerep.jsp" %>

  <frame scrolling="no" src ="w4maazhd.jsp?JB=<m:out expr='$G(JB)' />&COLOR=DRW" name="hd" id="idhd" />

  <frame src ="w4maazan.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>



































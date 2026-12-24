
<html>
<!-- --------------- w4mrkm.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Many report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4MRKM" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4MRKM")' />
</m:if>
<m:exec expr='D INIT^W4MRKM' /> 

<%@ include file="w800.jsp" %>

 <frameset rows = "14%,86%" frameborder="0">

  <frame scrolling="no" src ="w4mrkmhd.jsp?JB=<m:out expr='$G(JB)' />&COLOR=DRW" name="hd" id="idhd" />

  <frame scrolling="yes" src ="w4mrkmrep.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="rep" id="idrep"  />

 </frameset>

</m:session>
</html>



































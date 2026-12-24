
<html>
<!-- --------------- W4TIMPR.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Many report</title>
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4TIMPR")' />
</m:if>

  <%@ include file="w4framerep.jsp" %>

  <frame scrolling="no" src ="w4timprhd.jsp?JB=<m:out expr='$G(JB)' />" name="hd" id="idhd" />

  <frame src ="w4timprbd.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="bd" id="idbd" />

 </frameset>

</m:session>
</html>



































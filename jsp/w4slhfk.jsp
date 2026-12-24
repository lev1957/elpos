
<html>
<!-- --------------- W4SLHFK.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Many report</title>
<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4THN")' />
</m:if>

 <frameset rows = "14%,86%" frameborder="0">

  <frame scrolling="no" src ="w4slhfkhd.jsp?JB=<m:out expr='$G(JB)' />" name="hd" id="idhd" />

  <frame src ="w4slhfkbd.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="bd" id="idbd" />

 </frameset>

</m:session>
</html>



































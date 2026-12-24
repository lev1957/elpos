
<html>
<!-- --------------- W4RSTGNET.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Many report</title>
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4RSTGNET")' />
</m:if>

<%@ include file="w800.jsp" %>

  <%@ include file="w4framerep.jsp" %>

  <frame scrolling="no" src ="w4rstgnethd.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />" name="hd" id="idhd" />

  <frame src ="w4rstgnetrep.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>



































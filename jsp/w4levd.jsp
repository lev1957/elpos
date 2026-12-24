
<html>
<!-- --------------- W4LEVD.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Short workers report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4LEVD")' />
</m:if>
<m:exec expr='D INIT^W4LEVD' /> 

<%@ include file="w800.jsp" %>

 <frameset rows = "12%,88%" frameborder="0">

  <frame scrolling="no" src ="w4levdhd.jsp?JB=<m:out expr='$G(JB)' />&COLOR=DRW&REPN=<m:out expr='$G(%ARG("REPN"))' />&REPNAME=<m:out expr='$G(%ARG("REPNAME"))' />" name="hd" id="idhd" />

  <frame src ="w4rep.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>



































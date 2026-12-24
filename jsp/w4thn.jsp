
<html>
<!-- --------------- W4THN.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Work programm</title>
<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4THN")' />
</m:if>
<m:exec expr='D ^%W1ARG D PUT^%W1PRM("REPNAME","WORKPROGRAMM")' />

 <frameset rows = "<m:out expr='$S($$1024^W4WDSCR:"25%,75%",1:"20%,80%")' />" frameborder="0">

  <frame scrolling="no" src ="w4thnhd.jsp?JB=<m:out expr='$G(JB)' />&COLOR=DRW&SHOW=<m:out expr='+$G(%ARG("SHOW"))' />" name="hd" id="idhd" />

  <frame src ="w4thnrep.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>



































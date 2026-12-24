
<html>
<!-- --------------- W4REPTRH.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Many report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4REPTRH" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4REPTRH")' />
</m:if>
<m:exec expr='D INIT^W4REPTRH' /> 


 <%@ include file="w4framerep.jsp" %>

  <frame scrolling="no" src ="w4reptrhhd.jsp?JB=<m:out expr='$G(JB)' />&ITEMS=<m:out expr='$G(%ARG("ITEMS"))'/>&COLOR=DRW" name="hd" id="idhd" />

  <frame src ="w4reptrhbd.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>




































<html>
<!-- --------------- W4PARMH.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Change Price Report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4PARMH")' />
</m:if>
<m:exec expr='D INIT^W4DMANY' /> 

<%@ include file="w800.jsp" %>

  <%@ include file="w4framerep.jsp" %>

  <frame scrolling="no" src ="w4parmhhd.jsp?JB=<m:out expr='$G(JB)' />&COLOR=DRW" name="hd" id="idhd" />

  <frame src ="w4parmhreport.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>



































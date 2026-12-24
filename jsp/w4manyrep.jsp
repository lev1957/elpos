
<html>
<!-- --------------- W4MANYREP.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Many report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4MANYREP" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4MANYREP")' />
</m:if>
<m:exec expr='D INIT^W4DMANY' /> 

<%@ include file="w800.jsp" %>

  <%@ include file="w4framerep.jsp" %>

  <frame scrolling="no" src ="w4manyrephd.jsp?JB=<m:out expr='$G(JB)' />&COLOR=DRW&START=<m:out expr='$G(%ARG("START"))' />&MEDAT=<m:out expr='$G(%ARG("MEDAT"))' />&ADDAT=<m:out expr='$G(%ARG("ADDAT"))' />" name="hd" id="idhd" />

  <frame src ="w4manyreport.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>



































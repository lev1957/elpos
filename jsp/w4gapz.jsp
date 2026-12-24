
<html>
<!-- --------------- W4GAPZ.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Many report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4ZREP" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4GAPZ")' />
</m:if>
<m:exec expr='D INIT^W4GAPZ' /> 

<%@ include file="w800.jsp" %>

 <frameset rows = "14%,86%" frameborder="0">

  <frame scrolling="no" src ="w4gapzhd.jsp?JB=<m:out expr='$G(JB)' />&START=<m:out expr='$G(%ARG("START"))' />&MEDAT=<m:out expr='$G(%ARG("MEDAT"))'/>&ADDAT=<m:out expr='$G(%ARG("ADDAT"))' />" name="hd" id="idhd" />

  <frame src ="w4gapzreport.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>



































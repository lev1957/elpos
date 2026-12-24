
<html>
<!-- --------------- W4LKMHIST.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Many report</title>
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4LKMHIST" D ^%W1ARG' />
<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4LKMHIST")' />
</m:if>
<m:exec expr='S EEFROM="W4LKMHIST" D ^W3CSS' /> 

<%@ include file="w800.jsp" %>

 <frameset rows = "14%,86%" frameborder="0">

  <frame scrolling="no" src ="w4lkmhisthd.jsp?JB=<m:out expr='$G(JB)' />&COLOR=DRW" name="hd" id="idhd" />

  <frame src ="w4lkmhistrep.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>



































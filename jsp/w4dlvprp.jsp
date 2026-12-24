
<html>
<!-- --------------- W4DLVPRP.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Many report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4MANYREP" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4MANYREP")' />
</m:if>
  <%@ include file="w4framerep.jsp" %>

  <frame scrolling="no" src ="w4dlvprphd.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&RKZBR=<m:out expr='$G(%ARG("RKZBR"))' />&RKZPR=<m:out expr='$G(%ARG("RKZPR"))' />" name="hd" id="idhd" />

  <frame src ="w4dlvprprep.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>




































<html>
<!-- --------------- w4bithm.jsp ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Many report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DBITHM")' />
</m:if>

 <frameset rows = "14%,86%" frameborder="0">

  <frame scrolling="no" src ="w4dbithmhd.jsp?JB=<m:out expr='$G(JB)' />" name="hd" id="idhd" />

  <frame scrolling="yes" src ="w4dbithmrep.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="rep" id="idrep"  />

 </frameset>

</m:session>
</html>



































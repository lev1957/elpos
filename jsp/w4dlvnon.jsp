
<html>
<!-- --------------- w4dlvnon.jsp ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Many report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DLVNON")' />
</m:if>

 <frameset rows = "14%,86%" frameborder="0">

  <frame scrolling="no" src ="w4dlvnonhd.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />" name="hd" id="idhd" />

  <frame scrolling="yes" src ="w4dlvnonrep.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&SHOW=0" name="rep" id="idrep"  />

 </frameset>

</m:session>
</html>



































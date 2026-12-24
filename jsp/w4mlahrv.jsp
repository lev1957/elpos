<html>
<title> Item Groups - Profit Percent </title>
<!-- ---------------- w4mlahrv.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4")' />
</m:if>


 <frameset rows = "6%,94%" frameborder="0">

  <frame scrolling="no" src ="w4mlahrvhd.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=1" name="hd" id="idhd" />

  <frame src ="w4mlahrvidk.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=<m:out expr='$G(%ARG("FIRST"))'/>" name="par" id="idpar" />

 </frameset>

</m:session>
</html>


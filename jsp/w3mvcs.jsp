<html>
<meta http-equiv="pragma" content="no-cache" />
<title>Sale per sum</title>
<!-- ---------------- w3mvcs.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W3MVCS")' />
</m:if>

<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />
<m:exec expr='D PUT^%W1PRM("LKM",+$G(%ARG("LKM")))' />

<%@ include file="w800.jsp" %>

  <frameset rows = "80px,85%" frameborder="0" >

  <frame scrolling="no" src ="w3mvcshd.jsp?JB=<m:out expr='+$G(JB)' />"  name="hd" id="idhd" />

  <frame src ="w3mvcsidk.jsp?JB=<m:out expr='+$G(JB)' />" name="bd" id="idbd" />

 </frameset>

</m:session>
</html>






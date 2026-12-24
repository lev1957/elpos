<html>
<title> Manager's Table </title>
<!-- ---------------- w4tbmnlnet.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4")' />
</m:if>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />

<frameset rows = "6%,94%" frameborder="0">

  <frame scrolling="no" src ="w4tbmnlnethd.jsp?JB=<m:out expr='+$G(JB)' />" name="hd" id="idhd" />

  <frame src ="w4tbmnlnetidk.jsp?JB=<m:out expr='+$G(JB)' />" name="bd" id="idbd" />

 </frameset>

</m:session>
</html>




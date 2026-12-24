<html>
<title> Manager's Net Table </title>
<!-- ---------------- w4mnlnet.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4")' />
</m:if>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />

<frameset rows = "6%,94%" frameborder="0">

  <frame scrolling="no" src ="w4mnlnethd.jsp?JB=<m:out expr='+$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />" name="hd" id="idhd" />

  <frame src ="w4mnlnetidk.jsp?JB=<m:out expr='+$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />" name="bd" id="idbd" />

 </frameset>

</m:session>
</html>




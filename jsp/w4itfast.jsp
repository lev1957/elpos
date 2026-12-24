<html>
<title> Most used Items List </title>
<!-- ---------------- w4itfast.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4")' />
</m:if>

<m:exec expr='D ^%W1ARG' />

<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />

<frameset rows = "6%,94%" frameborder="0">

  <frame scrolling="no" src ="w4itfasthd.jsp?JB=<m:out expr='+$G(JB)' />&GLNM=<m:out expr='GLNM' />" name="hd" id="idhd" />

  <frame src ="w4itfastidk.jsp?JB=<m:out expr='+$G(JB)' />&GLNM=<m:out expr='GLNM'/>" name="prt" id="idprt" />

 </frameset>

</m:session>
</html>




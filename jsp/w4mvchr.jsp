<html>
<meta http-equiv="pragma" content="no-cache" />
<title>Discounts per houer</title>
<!-- ---------------- w4mvchr.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W4MVCHR")' />
</m:if>

<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />
<%@ include file="w800.jsp" %>

 <m:if expr='$$^W4TABLET=2' >
    <frameset rows = "10%,90%" frameborder="0" >
 </m:if>

 <m:if expr='($$^W4TABLET=2)=0' >
   <frameset rows = "80px,85%" frameborder="0" >
 </m:if>

  <frame scrolling="no" src ="w4mvchrhd.jsp?JB=<m:out expr='+$G(JB)' />"  name="hd" id="idhd" />

  <frame src ="w4mvchridk.jsp?JB=<m:out expr='+$G(JB)' />" name="bd" id="idbd" />

 </frameset>

</m:session>
</html>






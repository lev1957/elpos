<html>
<meta http-equiv="pragma" content="no-cache" />
<title>Sale per sum</title>
<!-- ---------------- w3mvcsah.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W3MVCSAH")' />
</m:if>

<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />
<%@ include file="w800.jsp" %>

 <m:if expr='$G(%ARG("PR800"))' >
    <frameset rows = "20%,80%" frameborder="0" >
 </m:if>
 <m:if expr='+$G(%ARG("PR800"))=0' >
   <frameset rows = "80px,85%" frameborder="0" >
 </m:if>

  <frame scrolling="no" src ="w3mvcsahhd.jsp?JB=<m:out expr='+$G(JB)' />"  name="hd" id="idhd" />

  <frame src ="w3mvcsahidk.jsp?JB=<m:out expr='+$G(JB)' />" name="bd" id="idbd" />

 </frameset>

</m:session>
</html>






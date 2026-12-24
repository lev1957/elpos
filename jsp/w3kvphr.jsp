<html>
<meta http-equiv="pragma" content="no-cache" />
<title>Create & update items groups content</title>
<!-- ---------------- w3kvphr.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W3KVPHR")' />
</m:if>

<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />

 <m:if expr='$$^W4TABLET=2' >
    <frameset rows = "12%,88%" frameborder="0" >
 </m:if>
 <m:if expr='($$^W4TABLET=2)=0' >
   <frameset rows = "85px,86%" frameborder="0" >
 </m:if>

  <frame scrolling="no" src ="w3kvphrhd.jsp?JB=<m:out expr='+$G(JB)' />"  name="hd" id="idhd" />

  <frame src ="w3kvphridk.jsp?JB=<m:out expr='+$G(JB)' />" name="kvp" id="idkvp" />

 </frameset>

</m:session>
</html>






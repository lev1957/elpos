<html>
<title>Create & update sales content</title>
<!-- ---------------- w3mvced.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='K JB' />
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W3MVC")' />
</m:if>
<m:if expr='($$^%W1LNG="H")=0' >
<frameset rows = "12%,88%" frameborder="0" >
</m:if>
<m:if expr='$$^%W1LNG="H"' >
<frameset rows = "8%,92%" frameborder="0" >
</m:if>
  <frame scrolling="no" src ="w3mvchd.jsp?JB=<m:out expr='JB' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="hd" id="idhd" />

  <frame src ="w3mvcidk.jsp?JB=<m:out expr='JB' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="mvc" id="idmvc" />

 </frameset>

</m:session>
</html>

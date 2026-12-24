<html>
<title>Items - Printers table </title>
<!-- ---------------- w3prmdped.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4")' />
</m:if>


<m:exec expr='D:$G(%ARG("FIRST")) KILL^%W1PRM("GRMDP") I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />

<m:if expr='(+$$^W4TABLET=2)=0!($$GRMDP^W3PRMDP=0)' >
 <frameset rows = "11%,89%" frameborder="0">
</m:if>

<m:if expr='$$^W4TABLET=2&$$GRMDP^W3PRMDP' >
 <frameset rows = "6%,94%" frameborder="0">
</m:if>

  <frame scrolling="no" src ="w3prmdphd.jsp?JB=<m:out expr='+$G(JB)' />&GRMDP=<m:out expr='$G(%ARG("GRMDP"))'/>&FIRST=<m:out expr='$G(%ARG("FIRST"))'/>" name="hd" id="idhd" />

  <frame src ="w3prmdpidk.jsp?JB=<m:out expr='+$G(JB)' />&CDKV=<m:out expr='$$FIRSTGR^W3PRMDP' />&GRMDP=<m:out expr='$G(%ARG("GRMDP"))'/>&FIRST=<m:out expr='$G(%ARG("FIRST"))'/>" name="par" id="idpar" />

 </frameset>

</m:session>
</html>


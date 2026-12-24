<html>
<meta http-equiv="pragma" content="no-cache" />
<title>Create & update items content</title>
<!-- ---------------- w3prthr.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W3PRTHR")' />
</m:if>

<m:exec expr='D:$G(%ARG("FIRST")) INIT^W3PRTHR' />

<%@ include file="w800.jsp" %>

  <frameset rows = "<m:out expr='$S($$^W4TABLET=2:"20%",1:"150px")' />,80%" frameborder="0" >

  <frame scrolling="no" src ="w3prthrhd.jsp?JB=<m:out expr='+$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV=<m:out expr='$S($G(%ARG("CDKV")):%ARG("CDKV"),1:$$FIRSTGR^W3PRTIDK)' />&NOPICTURES=<m:out expr='$G(%ARG("NOPICTURES"))' />"  name="hd" id="idhd" />

  <frame src ="w3prthridk.jsp?JB=<m:out expr='+$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV=<m:out expr='$S($G(%ARG("CDKV")):%ARG("CDKV"),1:$$FIRSTGR^W3PRTIDK)' />&SHOW=0" name="prt" id="idprt" />

 </frameset>

</m:session>
</html>






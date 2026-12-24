<html>
<meta http-equiv="pragma" content="no-cache" />
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>Items Table</title>
<!-- ---------------- w3prted.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W3PRTED")' />
</m:if>
<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />
 <%@ include file="w4framerep.jsp" %>

  <frame scrolling="no" src ="w3prthd.jsp?JB=<m:out expr='+$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV=<m:out expr='$S($G(%ARG("CDKV")):%ARG("CDKV"),1:$$FIRSTGR^W3PRTIDK)' />&NOPICTURES=<m:out expr='$G(%ARG("NOPICTURES"))' />&CSR=<m:out expr='$G(%ARG("CSR"))' />"  name="hd" id="idhd" />
  <frame 
   <m:if expr='+$$1024^W4WDSCR=0'> scrolling="no" </m:if>
   src ="w3prtidk.jsp?JB=<m:out expr='+$G(JB)' />&NOSHOW=1&ABCKV=0" name="prt" id="idprt" />

 </frameset>

</m:session>
</html>






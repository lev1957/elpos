<html>
<meta http-equiv="pragma" content="no-cache" />
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>Create & update items content</title>
<!-- ---------------- w4prttb.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W4PRTTB")' />
</m:if>
<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />
<%@ include file="w800.jsp" %>

 <m:if expr='$G(%ARG("PR800"))' >
    <frameset rows = "20%,80%" frameborder="0" >
 </m:if>
 <m:if expr='+$G(%ARG("PR800"))=0' >
   <frameset rows = "12%,88%" frameborder="0" >
 </m:if>

  <frame scrolling="no" src ="w4mlprttbhd.jsp?JB=<m:out expr='+$G(JB)' />&CDKV=<m:out expr='$S($G(%ARG("CDKV")):%ARG("CDKV"),1:$$FIRSTGR^W4MLPRTB)' />"  name="hd" id="idhd" />

  <frame src ="w4mlprttbbd.jsp?JB=<m:out expr='+$G(JB)' />&CDKV=<m:out expr='$S($G(%ARG("CDKV")):%ARG("CDKV"),1:$$FIRSTGR^W4MLPRTB)' />" name="prt" id="idprt" />

 </frameset>

</m:session>
</html>






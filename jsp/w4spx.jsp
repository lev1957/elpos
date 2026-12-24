<html>
<title>Create & update table</title>
<!-- ---------------- w4spx.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4SP")' />
</m:if>

<m:exec expr='D ^W4CSS' /> 

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D KILL^%W1PRM("TMP") K @$$^W4MAIN("TMPARG") M @$$^W4MAIN("TMPARG")=%ARG D INIT^W4SPIDKX,GLOBPRM^W4SPIDKX' />
<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />

<m:if expr='+$$GET^%W1PRM("PR800")=0' >
<frameset rows = "8%,92%" frameborder="0">
</m:if>
<m:if expr='+$$GET^%W1PRM("PR800")' >
<frameset rows = "13%,87%" frameborder="0">
</m:if>

  <frame scrolling="no" src ="w4sphdx.jsp?JB=<m:out expr='+$G(JB)' />&WIN=<m:out expr='$G(%ARG("WIN"))' />&VIEW=<m:out expr='$G(%ARG("VIEW"))' />" name="hd" id="idhd" />

  <frame src ="w4spidkx.jsp?JB=<m:out expr='+$G(JB)' />&GLOB=<m:out expr='$G(%ARG("GLOB"))' />&SCR=<m:out expr='$G(%ARG("SCR"))' />&TMP=<m:out expr='$G(%ARG("TMP"))' />&VIEW=<m:out expr='$G(%ARG("VIEW"))' />&WDCOL=<m:out expr='$G(%ARG("WDCOL"))' />&OLDDAT=1" name="bd" id="idbd" />

 </frameset>

</m:session>
</html>


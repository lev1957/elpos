<html>
<title>Create & update employes salary table </title>
<!-- ---------------- w4spslr.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4SP")' />
</m:if>
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='K @$$^W4MAIN("TMPARG") M @$$^W4MAIN("TMPARG")=%ARG D GLOBPRM^W4SPIDK' />
<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />

<m:if expr='+$$GET^%W1PRM("PR800")=0' >
<frameset rows = "8%,92%" frameborder="0">
</m:if>
<m:if expr='+$$GET^%W1PRM("PR800")' >
<frameset rows = "13%,87%" frameborder="0">
</m:if>

  <frame scrolling="no" src ="w4spslrhd.jsp?JB=<m:out expr='+$G(JB)' />" name="hd" id="idhd" />

  <frame src ="w4spslridk.jsp?JB=<m:out expr='+$G(JB)' />" name="bd" id="idbd" />

 </frameset>

</m:session>
</html>

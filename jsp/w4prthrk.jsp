<html>
<title>Items - Defined Comment table </title>
<!-- ---------------- w4prthrk.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4")' />
</m:if>


<m:if expr='+$$^W4TABLET=0&$$1024^W4WDSCR' >
<frameset rows = "11%,89%" frameborder="0">
</m:if>

<m:if expr='+$$^W4TABLET=0&(+$$1024^W4WDSCR=0)' >
<frameset rows = "10%,90%" frameborder="0">
</m:if>

<m:if expr='$$^W4TABLET=1' >
<frameset rows = "12%,88%" frameborder="0">
</m:if>

<m:if expr='$$^W4TABLET=2' >
<frameset rows = "8%,92%" frameborder="0">
</m:if>

  <frame scrolling="no" src ="w4prthrkhd.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=<m:out expr='$G(%ARG("FIRST"))'/>" name="hd" id="idhd" />

  <frame src ="w4prthrkidk.jsp?JB=<m:out expr='+$G(JB)' />&CDKV=<m:out expr='$$^W3FRSTGR' />&FIRST=<m:out expr='$G(%ARG("FIRST"))'/>" name="par" id="idpar" />

 </frameset>

</m:session>
</html>

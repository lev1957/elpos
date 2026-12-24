<html>
<title>Items - pos table </title>
<!-- ---------------- w4grpos.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4")' />
</m:if>


<m:exec expr='D PUT^%W1PRM("SUGS",+$G(%ARG("SUGS"))) I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />

<m:if expr='+$$GET^%W1PRM("PR800")=0' >
<frameset rows = "9%,91%" frameborder="0">
</m:if>
<m:if expr='+$$GET^%W1PRM("PR800")' >
<frameset rows = "13%,87%" frameborder="0">
</m:if>

  <frame scrolling="no" src ="w4grposhd.jsp?JB=<m:out expr='+$G(JB)' />&SORT=<m:out expr='$G(%ARG("SORT"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))'/>" name="hd" id="idhd" />

  <frame src ="w4grposidk.jsp?JB=<m:out expr='+$G(JB)' />&SORT=<m:out expr='$G(%ARG("SORT"))' />&FIRST=<m:out expr='$G(%ARG("FIRST"))'/>" name="gr" id="idgr" />

 </frameset>

</m:session>
</html>

<html>
<title>Item's order</title>
<!-- ---------------- w3prsded.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG S %ARG("NOVWHIDE")=1 I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />

<m:if expr='+$$GET^%W1PRM("PR800")=0' >
<frameset rows = "9%,91%" frameborder="0">
</m:if>
<m:if expr='+$$GET^%W1PRM("PR800")' >
<frameset rows = "13%,87%" frameborder="0">
</m:if>

  <frame scrolling="no" src ="w3prsdhd.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&ADD=<m:out expr='$G(%ARG("ADD"))' />&CDKV=<m:out expr='$S($G(%ARG("CDKV")):%ARG("CDKV"),1:$$FIRSTGR^W3KVPIDK)' />" name="hd" id="idhd" />

  <frame src ="w3prsdk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&ADD=<m:out expr='$G(%ARG("ADD"))' />&NOSHOW=1&FIRST=1" name="par" id="idpar" />

 </frameset>

</m:session>
</html>

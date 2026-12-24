<html>
<title>Send Items List</title>
<!-- ---------------- w4prtsnd.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />

<m:if expr='+$$GET^%W1PRM("PR800")=0' >
<frameset rows = "9%,91%" frameborder="0">
</m:if>
<m:if expr='+$$GET^%W1PRM("PR800")' >
<frameset rows = "13%,87%" frameborder="0">
</m:if>

  <frame scrolling="no" src ="w4prtsndhd.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="hd" id="idhd" />

  <frame src ="w4prtsndidk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV=ALL" name="par" id="idpar" />

 </frameset>

</m:session>
</html>
